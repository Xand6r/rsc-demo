// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.0;

import {BasicDemoReactiveContract} from "../src/BasicDemoReactiveContract.sol";
import {console2} from "../lib/forge-std/src/console2.sol";
import {Script} from "../lib/forge-std/src/Script.sol";

contract BasicDemoReactiveContractScript is Script {
    address private constant SERVICE =
        0x0000000000000000000000000000000000fffFfF;
    uint256 private constant ORIGIN_CHAIN_ID = 11155111; // Sepolia
    uint256 private constant DESTINATION_CHAIN_ID = 5318007; // Reactive Lasna
    address private constant ORIGIN_CONTRACT =
        0xaA8E23Fb1079EA71e0a56F48a2aA51851D8433D0;
    // Keccak-256 of "Transfer(address,address,uint256)".
    // Derive with: cast keccak "Transfer(address,address,uint256)"
    uint256 private constant TRANSFER_TOPIC =
        0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef;
    address private constant CALLBACK_CONTRACT =
        0x000000000000000000000000000000000000dEaD;

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        uint256 value = 1 ether;

        vm.startBroadcast(deployerPrivateKey);
        BasicDemoReactiveContract deployed = new BasicDemoReactiveContract{
            value: value
        }(
            SERVICE,
            ORIGIN_CHAIN_ID,
            DESTINATION_CHAIN_ID,
            ORIGIN_CONTRACT,
            TRANSFER_TOPIC,
            CALLBACK_CONTRACT
        );
        vm.stopBroadcast();

        console2.log("BasicDemoReactiveContract:", address(deployed));
    }
}
