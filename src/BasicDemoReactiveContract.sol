// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.0;

import "reactive-lib/src/interfaces/IReactive.sol";
import "reactive-lib/src/abstract-base/AbstractReactive.sol";
import "reactive-lib/src/interfaces/ISystemContract.sol";

contract BasicDemoReactiveContract is IReactive, AbstractReactive {
    uint256 public originChainId;
    uint256 public destinationChainId;
    uint256 public topic0;
    address public originContract;
    address public callback;
    uint64 private constant GAS_LIMIT = 1_000_000;

    constructor(
        address _service,
        uint256 _originChainId,
        uint256 _destinationChainId,
        address _contract,
        uint256 _topic_0,
        address _callback
    ) payable {
        service = ISystemContract(payable(_service));

        originChainId = _originChainId;
        destinationChainId = _destinationChainId;
        originContract = _contract;
        topic0 = _topic_0;
        callback = _callback;

        if (!vm) {
            service.subscribe(
                originChainId,
                originContract,
                topic0,
                REACTIVE_IGNORE,
                REACTIVE_IGNORE,
                REACTIVE_IGNORE
            );
        }
    }

    function react(LogRecord calldata log) external vmOnly {
        if (log.topic_0 != topic0) {
            return;
        }

        bytes memory payload = abi.encodeWithSignature(
            "callback(address)",
            address(0)
        );
        emit Callback(destinationChainId, callback, GAS_LIMIT, payload);
    }
}
