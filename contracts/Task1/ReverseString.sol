// SPDX-License-Identifier: MIT
pragma solidity ^0.8.21;


contract ReverseString {


    function reverseString(string memory from) external pure returns(string memory) {
        bytes memory temp = bytes(from); // convert string to bytes
        uint length = bytes(from).length; // get length of the string
        for (uint i = 0; i < length / 2; i++) {
            (temp[i], temp[length - 1 - i]) = (temp[length - 1 - i], temp[i]); // swap characters
        }
        return string(temp); // convert bytes back to string
    }

}