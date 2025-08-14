# ReputaFi

## Next-Generation Social Reputation & Content Monetization Hub

[![Stacks](https://img.shields.io/badge/Stacks-Blockchain-purple)](https://www.stacks.co/)
[![Clarity](https://img.shields.io/badge/Clarity-Smart%20Contract-blue)](https://clarity-lang.org/)
[![Bitcoin](https://img.shields.io/badge/Secured%20by-Bitcoin-orange)](https://bitcoin.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## 🌟 Overview

ReputaFi revolutionizes digital content creation by establishing a trustless, Bitcoin-backed ecosystem where creators earn based on community validation and content quality metrics. Built on the Stacks blockchain, ReputaFi leverages cryptoeconomic incentives to foster authentic engagement while combating spam and low-quality content.

### Key Features

- **🛡️ Reputation-Based Economy**: Build verifiable reputation through meaningful contributions
- **💰 Bitcoin-Denominated Rewards**: Earn STX tokens via community curation and quality content
- **🔒 Stake-to-Participate**: Skin-in-the-game mechanism ensures quality participation
- **🎯 Algorithmic Quality Scoring**: Fair value distribution based on community validation
- **🌐 Self-Governing Ecosystem**: Prioritizes substance over noise through decentralized governance

---

## 🏗️ Architecture

ReputaFi is built as a Clarity smart contract on the Stacks blockchain, providing:

- **Trustless Operations**: No central authority controls the platform
- **Bitcoin Security**: Inherits Bitcoin's security model through Stacks
- **Transparent Mechanics**: All operations are on-chain and verifiable
- **Economic Sustainability**: Built-in incentive mechanisms for long-term viability

### Core Components

1. **User Management System**
   - Registration and profile management
   - Reputation scoring and tracking
   - Stake-based participation

2. **Content Publishing Platform**
   - Decentralized content storage references
   - Quality-based reward distribution
   - Community-driven curation

3. **Voting & Curation Mechanism**
   - Stake-weighted voting system
   - Anti-spam protection
   - Reputation-based influence

4. **Social Graph Integration**
   - Follow/unfollow functionality
   - Social reputation signals
   - Community building tools

---

## 🚀 Getting Started

### Prerequisites

- [Node.js](https://nodejs.org/) (v18 or higher)
- [Clarinet](https://docs.hiro.so/clarinet) CLI tool
- [Git](https://git-scm.com/)

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/paul-emmy/ReputaFi.git
   cd ReputaFi
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Verify installation**

   ```bash
   clarinet check
   ```

### Development Setup

1. **Run tests**

   ```bash
   npm test
   ```

2. **Watch mode for development**

   ```bash
   npm run test:watch
   ```

3. **Generate coverage report**

   ```bash
   npm run test:report
   ```

---

## 📋 Contract Interface

### Core Functions

#### User Management

```clarity
;; Register as a new user
(define-public (register-user))

;; Stake STX tokens to increase platform influence
(define-public (stake-tokens (amount uint)))

;; Withdraw staked tokens
(define-public (unstake-tokens (amount uint)))
```

#### Content Operations

```clarity
;; Publish new content with stake backing
(define-public (create-content 
  (content-hash (string-ascii 64))
  (title (string-utf8 100))
  (category (string-ascii 20))
  (stake-backing uint)))

;; Vote on content quality
(define-public (vote-content 
  (content-id uint) 
  (vote-positive bool)))

;; Claim earned rewards for quality content
(define-public (claim-content-rewards (content-id uint)))
```

#### Social Features

```clarity
;; Follow another user
(define-public (follow-user (user-to-follow principal)))

;; Unfollow a user
(define-public (unfollow-user (user-to-unfollow principal)))
```

### Read-Only Functions

```clarity
;; Get user profile and reputation
(define-read-only (get-user-profile (user principal)))

;; Get content details and metrics
(define-read-only (get-content-details (content-id uint)))

;; Calculate content quality score
(define-read-only (calculate-content-quality (content-id uint)))

;; Compute comprehensive trust score
(define-read-only (calculate-trust-score (user principal)))
```

---

## 🔧 Configuration

### Protocol Parameters

| Parameter | Default Value | Description |
|-----------|---------------|-------------|
| `min-stake-amount` | 1,000,000 µSTX | Minimum stake required to participate |
| `reputation-multiplier` | 100 | Multiplier for reputation calculations |
| `platform-fee-rate` | 50 (0.5%) | Platform fee on transactions |

### Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| 100 | `err-owner-only` | Operation restricted to contract owner |
| 101 | `err-not-found` | Requested resource not found |
| 102 | `err-already-exists` | Resource already exists |
| 103 | `err-insufficient-funds` | Insufficient balance for operation |
| 104 | `err-unauthorized` | Unauthorized access attempt |
| 105 | `err-invalid-amount` | Invalid amount specified |
| 106 | `err-self-interaction` | Self-interaction not allowed |
| 107 | `err-already-voted` | User has already voted |
| 108 | `err-invalid-score` | Invalid score value |
| 109 | `err-stake-required` | Stake required for operation |
| 110 | `err-cooldown-active` | Operation in cooldown period |
| 111 | `err-invalid-input` | Invalid input parameters |

---

## 🧪 Testing

The project includes comprehensive test coverage using Vitest and the Clarinet SDK.

### Running Tests

```bash
# Run all tests
npm test

# Run tests with coverage
npm run test:report

# Watch mode for continuous testing
npm run test:watch
```

### Test Structure

```
tests/
├── ReputaFi.test.ts          # Main contract tests
├── user-management.test.ts   # User registration and staking tests
├── content-creation.test.ts  # Content publishing tests
├── voting-system.test.ts     # Voting mechanism tests
└── social-features.test.ts   # Social graph tests
```

---

## 📊 Economics Model

### Reputation System

- **Initial Reputation**: 100 points for new users
- **Content Creation Bonus**: +10 points per published content
- **Voting Participation**: +1 point per vote cast
- **Quality Content Rewards**: Variable based on community validation

### Staking Mechanism

- **Minimum Stake**: 1 STX (1,000,000 µSTX)
- **Voting Weight**: Base weight + (reputation ÷ 100) + (stake ÷ 1,000,000)
- **Reputation Bonus**: +1 point per 100,000 µSTX staked

### Reward Distribution

- **Quality Score Calculation**: (positive votes × 1000) ÷ total votes
- **Reward Formula**: (quality score × reward pool) ÷ 10,000
- **Platform Fee**: 0.5% of all transactions

---

## 🛡️ Security Features

### Input Validation

- Content hash validation (32-64 characters)
- Title length limits (1-100 UTF-8 characters)
- Category restrictions (1-20 ASCII characters)
- Amount bounds checking with reasonable limits

### Anti-Abuse Mechanisms

- **Stake Requirements**: Users must stake tokens to participate
- **Self-Interaction Prevention**: Users cannot vote on their own content
- **Duplicate Vote Protection**: One vote per user per content
- **Reputation-Based Weighting**: Higher reputation users have more influence

### Access Controls

- **Owner-Only Functions**: Emergency controls and configuration
- **User Authorization**: Creator-only reward claiming
- **Contract State Management**: Toggle contract operations

---

## 🚀 Deployment

### Local Deployment

1. **Start local Stacks node**

   ```bash
   clarinet integrate
   ```

2. **Deploy contract**

   ```bash
   clarinet deploy --network=devnet
   ```

### Testnet Deployment

1. **Configure testnet settings**

   ```bash
   # Edit settings/Testnet.toml
   ```

2. **Deploy to testnet**

   ```bash
   clarinet deploy --network=testnet
   ```

### Mainnet Deployment

1. **Configure mainnet settings**

   ```bash
   # Edit settings/Mainnet.toml
   ```

2. **Deploy to mainnet**

   ```bash
   clarinet deploy --network=mainnet
   ```

---

## 📈 Roadmap

### Phase 1: Core Platform (Current)

- [x] Basic user registration and staking
- [x] Content creation and publishing
- [x] Voting and reputation system
- [x] Reward distribution mechanism

### Phase 2: Enhanced Features

- [ ] Advanced content categorization
- [ ] Improved spam detection algorithms
- [ ] Mobile-friendly interface
- [ ] API development

### Phase 3: Ecosystem Expansion

- [ ] Cross-chain compatibility
- [ ] NFT integration
- [ ] DAO governance implementation
- [ ] Third-party developer tools

### Phase 4: Scale & Optimize

- [ ] Performance optimizations
- [ ] Advanced analytics
- [ ] Enterprise partnerships
- [ ] Global community programs

---

## 🤝 Contributing

We welcome contributions from the community! Please read our [Contributing Guidelines](CONTRIBUTING.md) before submitting PRs.

### Development Process

1. Fork the repository
2. Create a feature branch
3. Write tests for new functionality
4. Implement your changes
5. Run the full test suite
6. Submit a pull request

### Code Style

- Follow Clarity best practices
- Use descriptive variable and function names
- Include comprehensive comments
- Write unit tests for all new features

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- Stacks Foundation for blockchain infrastructure
- Clarity language developers
- The open-source community
- Early adopters and beta testers
