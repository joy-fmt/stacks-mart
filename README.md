# StacksMart - Next-Generation Commerce Platform

[![Clarity Version](https://img.shields.io/badge/Clarity-3.0-blue)](https://docs.stacks.co/clarity/)
[![Stacks Blockchain](https://img.shields.io/badge/Stacks-Bitcoin%20L2-orange)](https://stacks.org/)
[![License](https://img.shields.io/badge/License-ISC-green.svg)](LICENSE)
[![Tests](https://img.shields.io/badge/Tests-Vitest-yellow)](https://vitest.dev/)

## 🚀 Overview

StacksMart is a revolutionary blockchain-native marketplace ecosystem that transforms traditional e-commerce through intelligent auction mechanics, immutable reputation systems, and Bitcoin-secured transactions. Built on the Stacks blockchain, it combines Bitcoin's security with smart contract programmability to create an unprecedented marketplace experience.

### ✨ Key Features

- **🔐 Blockchain-Native Security**: Built on Bitcoin's security model via Stacks L2
- **🏪 Brand Verification System**: Immutable merchant identity and reputation tracking
- **💰 Dual Commerce Models**: Direct sales and competitive auction marketplace
- **⏰ Time-Bound Auctions**: Smart contract-enforced bidding with automatic escrow
- **⭐ Community Reviews**: Decentralized feedback and rating system
- **💸 Transparent Fee Structure**: 2.5% platform fee with automatic distribution
- **🔒 Atomic Settlements**: Guaranteed payment processing with escrow protection

## 🏗 Architecture

### Smart Contract Structure

```
StacksMart Contract
├── Brand Management System
│   ├── Brand Registration
│   └── Verification Process
├── Direct Sales Marketplace
│   ├── Product Listing
│   └── Instant Purchase
├── Auction Engine
│   ├── Auction Creation
│   ├── Competitive Bidding
│   └── Automatic Settlement
└── Review System
    ├── Rating Submission
    └── Feedback Storage
```

### Core Data Structures

| Map | Purpose | Key | Value |
|-----|---------|-----|-------|
| `Brands` | Merchant verification | `principal` | Brand metadata & status |
| `Products` | Product catalog | `uint` | Product details & availability |
| `Auctions` | Auction state | `uint` | Bidding data & timing |
| `Reviews` | Community feedback | `{product-id, reviewer}` | Rating & comments |

## 🛠 Installation & Setup

### Prerequisites

- [Clarinet CLI](https://docs.hiro.so/clarinet/) v2.0+
- [Node.js](https://nodejs.org/) v18+
- [Git](https://git-scm.com/)

### Quick Start

1. **Clone the repository**

   ```bash
   git clone https://github.com/your-org/stacks-mart.git
   cd stacks-mart
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Check contract syntax**

   ```bash
   clarinet check
   ```

4. **Run tests**

   ```bash
   npm test
   ```

5. **Start development console**

   ```bash
   clarinet console
   ```

## 📖 Usage Guide

### For Merchants

#### 1. Register Your Brand

```clarity
(contract-call? .stacks-mart register-brand "YourBrandName")
```

#### 2. List Products for Direct Sale

```clarity
(contract-call? .stacks-mart list-product 
  "Product Name" 
  "Detailed product description" 
  u1000000) ;; Price in microSTX
```

#### 3. Create Auctions

```clarity
(contract-call? .stacks-mart create-auction 
  "Auction Item Name" 
  "Item description" 
  u500000   ;; Minimum bid in microSTX
  u144)     ;; Duration in blocks (~24 hours)
```

### For Buyers

#### 1. Purchase Products Directly

```clarity
(contract-call? .stacks-mart purchase-product u1) ;; Product ID
```

#### 2. Participate in Auctions

```clarity
(contract-call? .stacks-mart place-bid u1 u750000) ;; Product ID, Bid amount
```

#### 3. Leave Reviews

```clarity
(contract-call? .stacks-mart add-review 
  u1                    ;; Product ID
  u5                    ;; Rating (1-5)
  "Excellent product!") ;; Comment
```

### Data Queries

#### Get Product Information

```clarity
(contract-call? .stacks-mart get-product u1)
```

#### Check Brand Status

```clarity
(contract-call? .stacks-mart get-brand 'SP1ABC...)
```

#### View Auction Details

```clarity
(contract-call? .stacks-mart get-auction u1)
```

## 🧪 Testing

### Run Test Suite

```bash
# Run all tests
npm test

# Run tests with coverage
npm run test:report

# Watch mode for development
npm run test:watch
```

### Test Categories

- **Unit Tests**: Individual function testing
- **Integration Tests**: Multi-function workflows
- **Error Handling**: Edge cases and failure modes
- **Gas Optimization**: Transaction cost analysis

## 🔧 Configuration

### Network Settings

- **Devnet**: Local development (see `settings/Devnet.toml`)
- **Testnet**: Public test network (see `settings/Testnet.toml`)
- **Mainnet**: Production network (see `settings/Mainnet.toml`)

### Platform Parameters

| Parameter | Value | Description |
|-----------|-------|-------------|
| Platform Fee | 2.5% | Automatic fee on all transactions |
| Min Auction Duration | 10 blocks | Minimum auction length |
| Min Name Length | 1 char | Product/brand name minimum |
| Max Rating | 5 | Review rating scale |

## 🚀 Deployment

### Testnet Deployment

```bash
clarinet deployments generate --testnet
clarinet deployments apply --testnet
```

### Mainnet Deployment

```bash
clarinet deployments generate --mainnet
clarinet deployments apply --mainnet
```

## 📊 Economic Model

### Fee Structure

- **Platform Fee**: 2.5% of transaction value
- **Fee Distribution**: Automatically sent to contract owner
- **Escrow**: Automatic for auctions, atomic for direct sales

### Gas Optimization

- Optimized data structures for minimal storage costs
- Efficient error handling to prevent wasted transactions
- Batched operations where possible

## 🔒 Security Features

### Access Controls

- **Owner Functions**: Brand verification restricted to contract owner
- **Brand Functions**: Product management restricted to verified brands
- **User Functions**: Public access with validation

### Validation Pipeline

- Input sanitization for all user data
- Price validation for economic attacks prevention
- Time-based validation for auction integrity
- Balance verification before fund transfers

### Error Handling

Comprehensive error code system with 12+ specific error types:

- `u100`: Owner-only access violation
- `u101`: Brand ownership validation failure
- `u102`: Invalid price parameters
- `u103`: Product not found
- And more...

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md).

### Development Workflow

1. Fork the repository
2. Create a feature branch
3. Write tests for new functionality
4. Ensure all tests pass
5. Submit a pull request

### Code Standards

- Follow Clarity best practices
- Maintain comprehensive test coverage
- Document all public functions
- Use descriptive variable names

## 📚 API Reference

### Public Functions

| Function | Parameters | Returns | Description |
|----------|------------|---------|-------------|
| `register-brand` | `name` | `(response bool uint)` | Register new merchant brand |
| `list-product` | `name`, `description`, `price` | `(response bool uint)` | Create product listing |
| `purchase-product` | `product-id` | `(response bool uint)` | Buy product instantly |
| `create-auction` | `name`, `description`, `min-price`, `duration` | `(response bool uint)` | Start new auction |
| `place-bid` | `product-id`, `bid-amount` | `(response bool uint)` | Submit auction bid |
| `end-auction` | `product-id` | `(response bool uint)` | Finalize auction |
| `add-review` | `product-id`, `rating`, `comment` | `(response bool uint)` | Submit product review |

### Read-Only Functions

| Function | Parameters | Returns | Description |
|----------|------------|---------|-------------|
| `get-product` | `product-id` | `(response (optional {...}) uint)` | Retrieve product details |
| `get-brand` | `brand` | `(response (optional {...}) uint)` | Get brand information |
| `get-auction` | `product-id` | `(response (optional {...}) uint)` | Fetch auction status |
| `get-review` | `product-id`, `reviewer` | `(response (optional {...}) uint)` | Get specific review |

## 🗺 Roadmap

### Phase 1 - Core Marketplace ✅

- [x] Brand registration system
- [x] Direct product sales
- [x] Basic auction mechanics
- [x] Review system

### Phase 2 - Enhanced Features 🚧

- [ ] Multi-category product organization
- [ ] Advanced auction types (Dutch, reserve)
- [ ] Reputation scoring algorithm
- [ ] Mobile SDK development

### Phase 3 - Ecosystem Expansion 📋

- [ ] Third-party integrations
- [ ] Cross-chain bridge support
- [ ] Governance token implementation
- [ ] Advanced analytics dashboard

## 📄 License

This project is licensed under the ISC License - see the [LICENSE](LICENSE) file for details.


## 🙏 Acknowledgments

- [Stacks Foundation](https://stacks.org/) for the amazing blockchain infrastructure
- [Hiro Systems](https://hiro.so/) for development tools and documentation
- [Clarity Language](https://docs.stacks.co/clarity/) for smart contract capabilities
- The Bitcoin community for the underlying security layer
