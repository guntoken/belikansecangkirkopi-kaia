# Buy Me a Coffee - Kaia dApp

A decentralized "Buy Me a Coffee" application built on the Kaia blockchain, allowing users to support creators by purchasing virtual coffees with cryptocurrency.

## 🚀 Features

- **Smart Contract**: Solidity contract for managing coffee purchases
- **Web3 Integration**: Connect wallets and interact with the blockchain
- **Kaia Network**: Deployed on Kaia's Kairos testnet
- **Modern UI**: Beautiful, responsive interface built with Next.js and Tailwind CSS
- **Real-time Updates**: See coffee purchases instantly as they happen

## 📁 Project Structure

```
kaia/
├── frontend/                 # Next.js frontend application
│   ├── src/
│   │   ├── app/             # App Router pages
│   │   ├── lib/             # Web3 and contract utilities
│   │   └── ...
│   └── package.json
├── smart-contract/           # Hardhat smart contract project
│   ├── contracts/           # Solidity smart contracts
│   ├── scripts/            # Deployment scripts
│   ├── test/               # Contract tests
│   └── hardhat.config.js
└── README.md               # This file
```

## 🛠 Tech Stack

### Smart Contract
- **Solidity**: Smart contract programming language
- **Hardhat**: Development environment for Ethereum software
- **Ethers.js**: Complete and compact library for interacting with the Ethereum Blockchain

### Frontend
- **Next.js 14**: React framework with App Router
- **TypeScript**: Type-safe JavaScript
- **Tailwind CSS**: Utility-first CSS framework
- **Web3Onboard**: Library for connecting wallets to dApps

### Blockchain
- **Kaia Network**: High-performance blockchain
- **Kairos Testnet**: Kaia's testnet for development

## 📋 Prerequisites

- Node.js (v16 or higher)
- npm or yarn
- MetaMask or compatible Web3 wallet
- KAIA tokens for testing (from Kairos faucet)

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone <repository-url>
cd kaia
```

### 2. Smart Contract Setup

```bash
cd smart-contract

# Install dependencies
npm install

# Compile the contract
npx hardhat compile

# Deploy to Kairos testnet
npx hardhat run scripts/deploy.js --network kairos
```

### 3. Frontend Setup

```bash
cd ../frontend

# Install dependencies
npm install

# Create environment file
cp .env.local.example .env.local

# Add your deployed contract address to .env.local:
# NEXT_PUBLIC_CONTRACT_ADDRESS=your_deployed_contract_address_here

# Run the development server
npm run dev
```

### 4. Configure Wallet

1. Install MetaMask or compatible wallet
2. Add Kaia Kairos Testnet to your wallet:
   - Network Name: Kairos Testnet
   - New RPC URL: https://public-en-kairos.node.kaia.io
   - Chain ID: 1001
   - Currency Symbol: KAIA
3. Get test KAIA tokens from the [Kairos Faucet](https://faucet.kaia.io/)

## 📄 Smart Contract Details

### BuyMeACoffee.sol

The main smart contract handles:
- Coffee purchases with name and message
- Storing all coffee purchases on-chain
- Owner withdrawal functionality
- Event emission for real-time updates

### Key Functions

- `buyCoffee(string memory _name, string memory _message)`: Purchase a coffee
- `getAllCoffees()`: Retrieve all coffee purchases
- `withdrawCoffeTips()`: Withdraw collected tips (owner only)

## 🌐 Frontend Features

- **Wallet Connection**: Connect MetaMask and other Web3 wallets
- **Purchase Form**: Buy coffee with custom name and message
- **Coffee Feed**: Display all recent coffee purchases
- **Responsive Design**: Works on desktop and mobile devices

## 🧪 Testing

### Smart Contract Tests

```bash
cd smart-contract
npx hardhat test
```

### Frontend Testing

```bash
cd frontend
npm run test
```

## 📱 Deployment

### Smart Contract Deployment

1. Set up your environment variables:
   ```bash
   export PRIVATE_KEY=your_private_key_here
   ```

2. Deploy to Kairos testnet:
   ```bash
   npx hardhat run scripts/deploy.js --network kairos
   ```

3. Copy the deployed contract address to your frontend `.env.local` file

### Frontend Deployment

The frontend can be deployed to any static hosting service:

```bash
cd frontend
npm run build
npm run start
```

## 🔧 Configuration

### Hardhat Configuration

The `hardhat.config.js` file includes:
- Kaia Kairos testnet configuration
- Compiler settings optimized for gas efficiency
- Network settings for deployment

### Web3Onboard Configuration

The Web3Onboard setup (`src/lib/web3onboard.ts`) includes:
- Kaia network configuration
- Injected wallet module (MetaMask, etc.)
- Account and provider management

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

If you need help or have questions:

1. Check the [Kaia Documentation](https://docs.kaia.io/)
2. Visit the [Hardhat Documentation](https://hardhat.org/docs)
3. Review the [Web3Onboard Documentation](https://onboard.blocknative.com/)

## 🔗 Useful Links

- [Kaia Official Website](https://kaia.io/)
- [Kairos Faucet](https://faucet.kaia.io/)
- [Kaia Explorer](https://kairos.kaiascan.io/)
- [MetaMask](https://metamask.io/)

## 📊 Project Status

- ✅ Smart Contract Development
- ✅ Frontend Development
- ✅ Kaia Network Integration
- ✅ Web3 Wallet Connection
- ✅ Basic UI/UX
- ⏳ Advanced Features (in progress)
- ⏳ Production Deployment
- ⏳ Mobile App Development

---

Built with ❤️ on Kaia Blockchain