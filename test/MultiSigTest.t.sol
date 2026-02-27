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

    modifier createContract() {
        vm.startBroadcast();

        factoryContract.createNewMultiSigContract(signer1, signer2, signer3, APPROVAL_COUNT);

        vm.stopBroadcast();

        _;
    }

    function setUp() public {
        MultiSigcript script = new MultiSigcript();

        factoryContract = script.run();
    }

    function testItCreatesANewMultiSigWalletContract() public createContract {
        

        vm.assertEq(factoryContract.getAllDeployedContractsLength(), 1);
    }

    function testInteraction() public createContract {
        address[] memory signersInMultiSigWalletInstance = factoryContract.interaction__getAllSigners(0);

        vm.assertEq(signersInMultiSigWalletInstance.length, 3);

        vm.assertEq(signersInMultiSigWalletInstance[0], signer1);
        vm.assertEq(signersInMultiSigWalletInstance[1], signer2);
        vm.assertEq(signersInMultiSigWalletInstance[2], signer3);
    }
}
