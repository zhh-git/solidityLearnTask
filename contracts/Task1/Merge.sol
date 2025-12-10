// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Merge {
    function merge(uint[] memory arr1, uint[] memory arr2) public pure returns (uint[] memory) {
         // 边界处理：空数组情况
        if (arr1.length == 0) return arr2;
        if (arr2.length == 0) return arr1;

        // 初始化指针和结果数组
        uint i = 0; // arr1 的指针
        uint j = 0; // arr2 的指针
        uint k = 0; // mergedArr 的指针
        uint mergedLength = arr1.length + arr2.length;
        uint[] memory mergedArr = new uint[](mergedLength); // 预分配数组长度，避免扩容

        // 双指针遍历，逐个比较取较小值
        while (i < arr1.length && j < arr2.length) {
            if (arr1[i] <= arr2[j]) {
                mergedArr[k] = arr1[i];
                i += 1;
            } else {
                mergedArr[k] = arr2[j];
                j += 1;
            }
            k++;
        }

        // 处理 arr1 剩余元素
        while (i < arr1.length) {
            mergedArr[k] = arr1[i];
            i++;
            k++;
        }

        // 处理 arr2 剩余元素
        while (j < arr2.length) {
            mergedArr[k] = arr2[j];
            j++;
            k++;
        }

        return mergedArr;
    }

    function mergeAndDeduplicate(uint[] memory arr1, uint[] memory arr2) public pure returns (uint[] memory) {
        uint[] memory merged = merge(arr1, arr2);
        if (merged.length == 0) return merged;

        // 去重逻辑（升序数组去重只需比较前一个元素）
        uint uniqueCount = 1; // 至少有一个唯一元素
        for (uint i = 1; i < merged.length; i++) {
            if (merged[i] != merged[uniqueCount - 1]) {
                merged[uniqueCount] = merged[i];
                uniqueCount++;
            }
        }

        // 截取唯一元素数组
        uint[] memory result = new uint[](uniqueCount);
        for (uint i = 0; i < uniqueCount; i++) {
            result[i] = merged[i];
        }
        return result;
    }
}