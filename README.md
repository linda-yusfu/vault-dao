# VaultDAO

## Community-Driven Treasury Management Protocol

[![Clarity Version](https://img.shields.io/badge/Clarity-3.0-blue)](https://clarity-lang.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Tests](https://img.shields.io/badge/Tests-Passing-brightgreen)](#testing)

VaultDAO is an autonomous treasury management system built on the Stacks blockchain that empowers communities to collectively control and allocate digital assets through democratic governance, transparent voting mechanisms, and time-locked security features.

## 🌟 Overview

VaultDAO revolutionizes decentralized fund management by creating a trustless environment where community members can:

- **Deposit STX tokens** and receive governance tokens in return
- **Participate in democratic governance** through weighted voting
- **Create and vote on proposals** for fund allocation
- **Execute community-approved initiatives** automatically
- **Secure funds** with time-locked withdrawals and multi-layered validation

## 🏗️ Architecture

### System Components

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Deposit       │    │   Governance    │    │   Execution     │
│   Management    │◄───┤     System      ├───►│    Engine       │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│ Time-Lock       │    │  Voting         │    │  Fund           │
│ Mechanism       │    │  Mechanism      │    │  Distribution   │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### Contract Architecture

The VaultDAO smart contract is organized into several key modules:

#### 1. **Treasury Management**

- **Deposits**: Secure STX deposits with time-lock mechanisms
- **Withdrawals**: Time-locked withdrawals with governance token burning
- **Balance Tracking**: Real-time balance management and validation

#### 2. **Governance System**

- **Token Issuance**: 1:1 governance tokens for deposited STX
- **Proposal Creation**: Community-driven proposal system
- **Weighted Voting**: Voting power proportional to governance token holdings
- **Execution Engine**: Automated execution of approved proposals

#### 3. **Security Framework**

- **Time Locks**: Configurable lock periods for deposits
- **Access Controls**: Owner-only administrative functions
- **Input Validation**: Comprehensive parameter validation
- **Double-Voting Prevention**: Ensures one vote per address per proposal

## 📊 Data Flow

### 1. Deposit Flow

```
User STX → Contract Treasury → Governance Tokens → User Balance
```

### 2. Proposal Flow

```
Proposal Creation → Voting Period → Execution (if approved) → Fund Transfer
```

### 3. Withdrawal Flow

```
User Request → Lock Period Check → Token Burn → STX Transfer
```

## 🔧 Core Functions

### Administrative Functions

- `initialize()` - Initialize the contract (owner only)

### Treasury Operations

- `deposit(amount)` - Deposit STX and receive governance tokens
- `withdraw(amount)` - Withdraw STX after lock period expires

### Governance Functions

- `create-proposal(description, amount, target, duration)` - Create funding proposals
- `vote(proposal-id, vote-for)` - Cast weighted votes on proposals
- `execute-proposal(proposal-id)` - Execute approved proposals

### Query Functions

- `get-balance(account)` - Get governance token balance
- `get-total-supply()` - Get total governance token supply
- `get-proposal(proposal-id)` - Get proposal details
- `get-deposit-info(account)` - Get deposit information
- `get-vote(proposal-id, voter)` - Get voting record

## 🔒 Security Features

### Time-Lock Mechanism

- **Default Lock Period**: ~10 days (1,440 blocks)
- **Configurable**: Adjustable by contract owner
- **Purpose**: Prevents immediate withdrawals and provides security buffer

### Governance Safeguards

- **Minimum Voting Period**: 1 day (144 blocks)
- **Maximum Voting Period**: 14 days (20,160 blocks)
- **Double-Voting Prevention**: One vote per address per proposal
- **Majority Requirement**: Proposals require more yes votes than no votes

### Input Validation

- **Minimum Deposit**: 1 STX (1,000,000 microSTX)
- **Zero Amount Protection**: Prevents zero-value transactions
- **Description Validation**: Ensures non-empty proposal descriptions
- **Target Validation**: Prevents proposals targeting the contract itself

## 🚀 Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Stacks smart contract development toolkit
- [Node.js](https://nodejs.org/) - For running tests
- [Stacks CLI](https://docs.stacks.co/stacks-cli) - For blockchain interactions

### Installation

1. Clone the repository:

```bash
git clone https://github.com/linda-yusfu/vault-dao.git
cd vault-dao
```

2. Install dependencies:

```bash
npm install
```

3. Verify contract syntax:

```bash
clarinet check
```

### Testing

Run the test suite:

```bash
npm test
```

Run tests with coverage and cost analysis:

```bash
npm run test:report
```

Watch mode for development:

```bash
npm run test:watch
```

### Deployment

1. Deploy to Stacks testnet:

```bash
clarinet deployments apply -p testnet
```

2. Initialize the contract:

```bash
# Call the initialize function after deployment
clarinet console
```

## 📋 Usage Examples

### Making a Deposit

```clarity
;; Deposit 5 STX to receive 5 governance tokens
(contract-call? .vault-dao deposit u5000000)
```

### Creating a Proposal

```clarity
;; Create a proposal to fund a community project
(contract-call? .vault-dao create-proposal 
  "Fund community hackathon prizes" 
  u2000000 
  'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7 
  u2016) ;; 14-day voting period
```

### Voting on a Proposal

```clarity
;; Vote YES on proposal #1
(contract-call? .vault-dao vote u1 true)

;; Vote NO on proposal #1
(contract-call? .vault-dao vote u1 false)
```

### Executing a Proposal

```clarity
;; Execute approved proposal #1
(contract-call? .vault-dao execute-proposal u1)
```

## 📊 Economic Model

### Governance Token Mechanics

- **Issuance Ratio**: 1:1 (1 governance token per 1 microSTX deposited)
- **Voting Weight**: Governance tokens determine voting power
- **Burn Mechanism**: Tokens are burned upon withdrawal

### Treasury Growth

- **Deposit Incentives**: Immediate governance participation
- **Lock Periods**: Encourage long-term commitment
- **Proposal Funding**: Democratic allocation of treasury funds

## 🛡️ Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| 100 | `err-owner-only` | Function restricted to contract owner |
| 101 | `err-not-initialized` | Contract not yet initialized |
| 102 | `err-already-initialized` | Contract already initialized |
| 103 | `err-insufficient-balance` | Insufficient balance for operation |
| 104 | `err-invalid-amount` | Invalid amount specified |
| 105 | `err-unauthorized` | Unauthorized operation |
| 106 | `err-proposal-not-found` | Proposal does not exist |
| 107 | `err-proposal-expired` | Proposal voting period expired |
| 108 | `err-already-voted` | Address already voted on proposal |
| 109 | `err-below-minimum` | Amount below minimum threshold |
| 110 | `err-locked-period` | Funds still in lock period |
| 111 | `err-transfer-failed` | STX transfer failed |
| 112 | `err-invalid-duration` | Invalid proposal duration |
| 113 | `err-zero-amount` | Zero amount not allowed |
| 114 | `err-invalid-target` | Invalid proposal target |
| 115 | `err-invalid-description` | Invalid proposal description |
| 116 | `err-invalid-proposal-id` | Invalid proposal ID |
| 117 | `err-invalid-vote` | Invalid vote value |

## 🤝 Contributing

We welcome contributions to VaultDAO! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes and add tests
4. Ensure all tests pass (`npm test`)
5. Commit your changes (`git commit -m 'Add amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

### Development Guidelines

- Follow Clarity best practices
- Add comprehensive tests for new features
- Update documentation for API changes
- Ensure security considerations are addressed

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🔗 Links

- [Stacks Blockchain](https://www.stacks.co/)
- [Clarity Language](https://clarity-lang.org/)
- [Clarinet Documentation](https://docs.hiro.so/clarinet)
