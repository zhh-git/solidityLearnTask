// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RomanNumeralConverter {
    // 预定义罗马数字的基础值和符号（贪心算法用）
    uint256[13] private values = [
        1000,
        900,
        500,
        400,
        100,
        90,
        50,
        40,
        10,
        9,
        5,
        4,
        1
    ];
    string[13] private symbols = [
        "M",
        "CM",
        "D",
        "CD",
        "C",
        "XC",
        "L",
        "XL",
        "X",
        "IX",
        "V",
        "IV",
        "I"
    ];

    //数字转罗马
    function intToRoma(uint256 num) public view returns (string memory) {
        string memory roman;
        for (uint256 i = 0; i < values.length; i++) {
            // 贪心匹配：当前数值 >= 基础值时，拼接符号并减去基础值
            while (num >= values[i]) {
                roman = string(abi.encodePacked(roman, symbols[i]));
                num -= values[i];
            }
            if (num == 0) break; // 提前退出优化
        }
        return roman;
    }

    //罗马转数字
    function romaToInt(string memory s) public pure returns (uint256) {
        uint i = 0;
        uint res = 0;
        bytes memory b = bytes(s);
        while (i < b.length - 1) {
            uint256 num1 = getNum(b[i]);
            uint256 num2 = getNum(b[i + 1]);
            if (num1 >= num2) {
                res += num1;
                i++;
            } else {
                res += num2 - num1;
                i += 2;
            }
        }
        if (i == b.length - 1) {
            res += getNum(b[i]);
        }
        return res;
    }

    function getNum(bytes32 b) private pure returns (uint256) {
        if (b == "I") {
            return 1;
        } else if (b == "V") {
            return 5;
        } else if (b == "X") {
            return 10;
        } else if (b == "L") {
            return 50;
        } else if (b == "C") {
            return 100;
        } else if (b == "D") {
            return 500;
        } else if (b == "M") {
            return 1000;
        }
        return 0;
    }
}
