// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
// import {MultiSigWallet} from "src/MultiSigWallet.sol";
import {MultiSigFactory} from "src/MultiSigFactory.sol";
import {MultiSigcript} from "script/MultiSigScript.s.sol";

contract MultiSigTest is Test {
    MultiSigFactory factoryContract;

    address signer1 = makeAddr("s1");
    address signer2 = makeAddr("s2");
    address signer3 = makeAddr("s3");
    uint8 constant APPROVAL_COUNT = 2;

    function setUp() public {
        MultiSigcript script = new MultiSigcript();

        vm.broadcast();
        factoryContract = script.run();
    }

    function testItCreatesANewMultiSigWalletContract() public {
        vm.broadcast();
        factoryContract.createNewMultiSigContract(signer1, signer2, signer3, APPROVAL_COUNT);

        vm.assertEq(factoryContract.getAllDeployedContractsLength(), 1);
    }
}
