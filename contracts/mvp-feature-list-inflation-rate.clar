;; MVP Feature List Inflation Rate Tracker
;; Tracks how "minimum" viable product feature lists grow exponentially
;; before the first line of code is written

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-project-not-found (err u101))
(define-constant err-not-project-owner (err u102))
(define-constant err-invalid-feature-count (err u103))
(define-constant err-project-already-exists (err u104))
(define-constant err-feature-already-exists (err u105))
(define-constant err-invalid-priority (err u106))
(define-constant err-no-features (err u107))

;; Data Variables
(define-data-var project-counter uint u0)
(define-data-var feature-counter uint u0)

;; Data Maps
(define-map projects
  { project-id: uint }
  {
    owner: principal,
    project-name: (string-ascii 100),
    initial-feature-count: uint,
    current-feature-count: uint,
    creation-block: uint,
    last-update-block: uint,
    status: (string-ascii 20)
  }
)

(define-map features
  { feature-id: uint }
  {
    project-id: uint,
    feature-name: (string-ascii 100),
    priority: uint,
    added-block: uint,
    is-original: bool
  }
)

(define-map project-features
  { project-id: uint, feature-id: uint }
  { exists: bool }
)

(define-map user-projects
  { user: principal, project-id: uint }
  { exists: bool }
)

;; Read-only functions
(define-read-only (get-project (project-id uint))
  (map-get? projects { project-id: project-id })
)

(define-read-only (get-feature (feature-id uint))
  (map-get? features { feature-id: feature-id })
)

(define-read-only (get-inflation-rate (project-id uint))
  (match (map-get? projects { project-id: project-id })
    project
    (let
      (
        (initial (get initial-feature-count project))
        (current (get current-feature-count project))
      )
      (if (is-eq initial u0)
        (ok u0)
        (ok (* (/ (* (- current initial) u10000) initial) u100))
      )
    )
    err-project-not-found
  )
)

(define-read-only (get-project-statistics (project-id uint))
  (match (map-get? projects { project-id: project-id })
    project
    (ok {
      project-name: (get project-name project),
      initial-features: (get initial-feature-count project),
      current-features: (get current-feature-count project),
      features-added: (- (get current-feature-count project) (get initial-feature-count project)),
      creation-block: (get creation-block project),
      last-update: (get last-update-block project),
      status: (get status project)
    })
    err-project-not-found
  )
)

(define-read-only (calculate-scope-creep-severity (project-id uint))
  (match (get-inflation-rate project-id)
    inflation-rate
    (ok
      (if (>= inflation-rate u30000)
        "CRITICAL"
        (if (>= inflation-rate u20000)
          "SEVERE"
          (if (>= inflation-rate u10000)
            "MODERATE"
            (if (>= inflation-rate u5000)
              "MILD"
              "MINIMAL"
            )
          )
        )
      )
    )
    error
    (err error)
  )
)

(define-read-only (get-project-count)
  (ok (var-get project-counter))
)

(define-read-only (is-project-owner (project-id uint) (user principal))
  (match (map-get? projects { project-id: project-id })
    project
    (ok (is-eq (get owner project) user))
    err-project-not-found
  )
)

;; Public functions
(define-public (create-project (initial-features uint) (project-name (string-ascii 100)))
  (let
    (
      (new-project-id (+ (var-get project-counter) u1))
    )
    (asserts! (> initial-features u0) err-invalid-feature-count)
    (asserts! (is-none (map-get? user-projects { user: tx-sender, project-id: new-project-id })) err-project-already-exists)
    
    (map-set projects
      { project-id: new-project-id }
      {
        owner: tx-sender,
        project-name: project-name,
        initial-feature-count: initial-features,
        current-feature-count: initial-features,
        creation-block: stacks-block-height,
        last-update-block: stacks-block-height,
        status: "ACTIVE"
      }
    )
    
    (map-set user-projects
      { user: tx-sender, project-id: new-project-id }
      { exists: true }
    )
    
    (var-set project-counter new-project-id)
    (ok new-project-id)
  )
)

(define-public (add-feature (project-id uint) (feature-name (string-ascii 100)) (priority uint))
  (let
    (
      (project (unwrap! (map-get? projects { project-id: project-id }) err-project-not-found))
      (new-feature-id (+ (var-get feature-counter) u1))
    )
    (asserts! (is-eq (get owner project) tx-sender) err-not-project-owner)
    (asserts! (and (>= priority u1) (<= priority u10)) err-invalid-priority)
    
    (map-set features
      { feature-id: new-feature-id }
      {
        project-id: project-id,
        feature-name: feature-name,
        priority: priority,
        added-block: stacks-block-height,
        is-original: false
      }
    )
    
    (map-set project-features
      { project-id: project-id, feature-id: new-feature-id }
      { exists: true }
    )
    
    (map-set projects
      { project-id: project-id }
      (merge project {
        current-feature-count: (+ (get current-feature-count project) u1),
        last-update-block: stacks-block-height
      })
    )
    
    (var-set feature-counter new-feature-id)
    (ok new-feature-id)
  )
)

(define-public (update-project-status (project-id uint) (new-status (string-ascii 20)))
  (let
    (
      (project (unwrap! (map-get? projects { project-id: project-id }) err-project-not-found))
    )
    (asserts! (is-eq (get owner project) tx-sender) err-not-project-owner)
    
    (map-set projects
      { project-id: project-id }
      (merge project {
        status: new-status,
        last-update-block: stacks-block-height
      })
    )
    
    (ok true)
  )
)

(define-public (remove-feature (project-id uint) (feature-id uint))
  (let
    (
      (project (unwrap! (map-get? projects { project-id: project-id }) err-project-not-found))
      (feature (unwrap! (map-get? features { feature-id: feature-id }) err-project-not-found))
    )
    (asserts! (is-eq (get owner project) tx-sender) err-not-project-owner)
    (asserts! (is-eq (get project-id feature) project-id) err-project-not-found)
    (asserts! (> (get current-feature-count project) u0) err-no-features)
    
    (map-delete project-features { project-id: project-id, feature-id: feature-id })
    
    (map-set projects
      { project-id: project-id }
      (merge project {
        current-feature-count: (- (get current-feature-count project) u1),
        last-update-block: stacks-block-height
      })
    )
    
    (ok true)
  )
)

(define-public (bulk-add-features (project-id uint) (count uint))
  (let
    (
      (project (unwrap! (map-get? projects { project-id: project-id }) err-project-not-found))
    )
    (asserts! (is-eq (get owner project) tx-sender) err-not-project-owner)
    (asserts! (> count u0) err-invalid-feature-count)
    
    (map-set projects
      { project-id: project-id }
      (merge project {
        current-feature-count: (+ (get current-feature-count project) count),
        last-update-block: stacks-block-height
      })
    )
    
    (ok true)
  )
)

;; title: mvp-feature-list-inflation-rate
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

