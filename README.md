## Foundry

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

## Deploy BasicDemoReactiveContract (Reactive Lasna)

Hardcoded deploy with Forge:

```shell
$ forge script script/BasicDemoReactiveContract.s.sol:BasicDemoReactiveContractScript \
  --rpc-url https://lasna-rpc.rnk.dev/ \
  --private-key $PRIVATE_KEY \
  --broadcast
```

Remix deploy values (Injected Provider — MetaMask, network: Reactive Lasna):

- `_service`: `0x0000000000000000000000000000000000fffFfF`
- `_originChainId`: `11155111` (Sepolia)
- `_destinationChainId`: `5318007` (Reactive Lasna)
- `_contract`: `0xaA8E23Fb1079EA71e0a56F48a2aA51851D8433D0` (USDT Sepolia)
- `_topic_0`: `0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef` (Transfer)
- `_callback`: `0x000000000000000000000000000000000000dEaD` (arbitrary)

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```
# rsc-demo
# rsc-demo
