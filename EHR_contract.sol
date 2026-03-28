// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EHRSystem {
    struct Patient {
        string name;
        uint256 age;
        string medicalHistory;
    }

    mapping(address => Patient) public patients;

    function addRecord(string memory _name, uint256 _age, string memory _history) public {
        patients[msg.sender] = Patient(_name, _age, _history);
    }

    function getRecord(address _patientAddr) public view returns (string memory, uint256, string memory) {
        Patient memory p = patients[_patientAddr];
        return (p.name, p.age, p.medicalHistory);
    }
}
