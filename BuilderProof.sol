// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BuilderProof {
    address public builder;
    string public builderName;
    string public projectDescription;
    uint256 public deployedAt;

    event ProjectVerified(
        address indexed builder,
        string builderName,
        string projectDescription,
        uint256 timestamp
    );

    constructor(string memory _builderName, string memory _projectDescription) {
        builder = msg.sender;
        builderName = _builderName;
        projectDescription = _projectDescription;
        deployedAt = block.timestamp;

        emit ProjectVerified(
            msg.sender,
            _builderName,
            _projectDescription,
            block.timestamp
        );
    }
}
