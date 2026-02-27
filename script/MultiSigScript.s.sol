// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {MultiSigFactory} from "src/MultiSigFactory.sol";

contract MultiSigcript is Script {
    function run() external returns (MultiSigFactory) {
        MultiSigFactory factoryContract;

        vm.startBroadcast();

        factoryContract = new MultiSigFactory();

        vm.stopBroadcast();

        return factoryContract;
    }
}
