// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.3;

import {MultiSigWallet} from "src/MultiSigWallet.sol";

contract MultiSigFactory {
    MultiSigWallet[] private allDeployedContracts;

    function createNewMultiSigContract(address _signer1, address _signer2, address _signer3, uint8 _approvalCountNeeded) external {
        MultiSigWallet newMultiSigContract = new MultiSigWallet(_signer1, _signer2, _signer3, _approvalCountNeeded);

        allDeployedContracts.push(newMultiSigContract);
    }

    function interaction__getAllSigners(uint index) external view returns (address[] memory) {
        return allDeployedContracts[index].getAllSigners();
    }

    function getAllDeployedContracts() external view returns (MultiSigWallet[] memory) {
      return allDeployedContracts;
    }

    function getAllDeployedContractsLength() external view returns (uint) {
      return allDeployedContracts.length;
    }
}