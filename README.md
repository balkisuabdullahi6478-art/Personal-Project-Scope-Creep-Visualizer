# Personal Project Scope Creep Visualizer

A blockchain-based system for tracking and visualizing the inevitable expansion of personal project requirements from "simple MVP" to "enterprise-grade distributed system."

## Overview

The Personal Project Scope Creep Visualizer is a smart contract system built on the Stacks blockchain using Clarity. It provides a transparent, immutable record of how personal projects evolve from minimal viable products into feature-laden, over-engineered solutions.

## Description

This project humorously yet accurately captures a common phenomenon in software development: scope creep. What starts as a "simple todo app" often transforms into a "distributed real-time collaborative platform with blockchain integration." This system helps developers:

- Track the inflation rate of MVP feature lists
- Monitor technology stack overengineering
- Visualize the gap between initial vision and final implementation
- Document the journey from simplicity to complexity

## Features

### MVP Feature List Inflation Rate Tracking
- Record initial project scope and feature count
- Track feature additions over time
- Calculate inflation percentage
- Identify when "minimum" stopped being minimum

### Technology Stack Overengineering Index
- Catalog technologies added to the project
- Count buzzword density (GraphQL, Redis, Kafka, ML, edge computing, etc.)
- Monitor stack complexity growth
- Generate overengineering scores

## Smart Contracts

### 1. `mvp-feature-list-inflation-rate.clar`
Tracks how minimum viable product feature lists grow exponentially before the first line of code is written. Records initial scope, tracks additions, and calculates the infamous 300% growth rate.

**Key Functions:**
- Create project with initial feature count
- Add features to project
- Calculate inflation rate
- Get project statistics
- Track timeline of feature additions

### 2. `technology-stack-overengineering-index.clar`
Monitors the accumulation of technologies, frameworks, and buzzwords in your project stack. Assigns overengineering scores based on complexity and necessity ratios.

**Key Functions:**
- Register technology stack for projects
- Add technologies to stack
- Calculate overengineering index
- Track buzzword density
- Generate complexity scores

## Technical Stack

- **Blockchain:** Stacks
- **Smart Contract Language:** Clarity
- **Development Framework:** Clarinet
- **Testing:** Vitest

## Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Node.js and npm
- Git

### Installation

```bash
# Clone the repository
git clone https://github.com/balkisuabdullahi6478-art/Personal-Project-Scope-Creep-Visualizer.git

# Navigate to project directory
cd Personal-Project-Scope-Creep-Visualizer

# Install dependencies
npm install

# Check contracts
clarinet check
```

### Running Tests

```bash
# Run contract tests
npm test

# Run with coverage
npm run test:coverage
```

### Deployment

```bash
# Deploy to testnet
clarinet deploy --testnet

# Deploy to mainnet
clarinet deploy --mainnet
```

## Usage Examples

### Creating a Project and Tracking Scope Creep

```clarity
;; Create a new project with initial 5 features
(contract-call? .mvp-feature-list-inflation-rate create-project u5 "Simple Todo App")

;; Add features as scope creeps
(contract-call? .mvp-feature-list-inflation-rate add-feature u1 "Real-time sync")
(contract-call? .mvp-feature-list-inflation-rate add-feature u1 "User authentication")
(contract-call? .mvp-feature-list-inflation-rate add-feature u1 "AI-powered suggestions")

;; Check inflation rate
(contract-call? .mvp-feature-list-inflation-rate get-inflation-rate u1)
```

### Tracking Technology Overengineering

```clarity
;; Register project stack
(contract-call? .technology-stack-overengineering-index register-stack u1 "Todo App Stack")

;; Add technologies
(contract-call? .technology-stack-overengineering-index add-technology u1 "GraphQL" u8)
(contract-call? .technology-stack-overengineering-index add-technology u1 "Redis" u7)
(contract-call? .technology-stack-overengineering-index add-technology u1 "Kafka" u9)
(contract-call? .technology-stack-overengineering-index add-technology u1 "Machine Learning" u10)

;; Calculate overengineering index
(contract-call? .technology-stack-overengineering-index calculate-index u1)
```

## Project Structure

```
Personal-Project-Scope-Creep-Visualizer/
├── contracts/
│   ├── mvp-feature-list-inflation-rate.clar
│   └── technology-stack-overengineering-index.clar
├── tests/
│   ├── mvp-feature-list-inflation-rate.test.ts
│   └── technology-stack-overengineering-index.test.ts
├── settings/
│   ├── Devnet.toml
│   ├── Testnet.toml
│   └── Mainnet.toml
├── Clarinet.toml
├── package.json
├── tsconfig.json
├── vitest.config.js
└── README.md
```

## Data Structures

### Project Record (MVP Contract)
- `project-id`: Unique identifier
- `owner`: Principal address of project creator
- `initial-feature-count`: Original planned features
- `current-feature-count`: Current total features
- `creation-block`: Block height when created
- `project-name`: Human-readable name

### Technology Stack Record
- `project-id`: Associated project identifier
- `owner`: Principal address
- `stack-name`: Description of the stack
- `technology-count`: Number of technologies added
- `total-complexity-score`: Cumulative complexity
- `creation-block`: Block height when registered

## Contributing

Contributions are welcome! This is a humorous but functional project that highlights real development challenges.

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License.

## Acknowledgments

- Inspired by every developer who has ever said "it's just a simple CRUD app"
- Dedicated to all projects that started with React and ended with a full microservices architecture
- Special thanks to the concept of YAGNI (You Aren't Gonna Need It) - which we all ignore

## Contact

GitHub: [@balkisuabdullahi6478-art](https://github.com/balkisuabdullahi6478-art)

Project Link: [https://github.com/balkisuabdullahi6478-art/Personal-Project-Scope-Creep-Visualizer](https://github.com/balkisuabdullahi6478-art/Personal-Project-Scope-Creep-Visualizer)

---

*"Every project starts as a weekend hack and ends as a distributed system." - Ancient Developer Proverb*
