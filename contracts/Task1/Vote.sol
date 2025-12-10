// SPDX-License-Identifier: MIT
pragma solidity ^0.8.21;

contract Voting {
    //候选人id => 候选人得票数
    mapping(string  => uint256) public voteMapping;

    //候选人数组
    string[] private  candidates;

    //投票
    function vote(string memory candidate) external {
        if (candidates.length < 0) {
            candidates.push(candidate);
        } else {
            bool isExit;
            for (uint i = 0; i < candidates.length; i ++) {
                if (keccak256(abi.encodePacked(candidates[i])) == keccak256(abi.encodePacked(candidate))) {
                    isExit = true;
                }
            }
            //不存在的才要插入，存在的不插入
            if (!isExit) {
                candidates.push(candidate);
            }
        }
        voteMapping[candidate] += 1;//加一票
    }

    function getVotes(string memory candidate) external view returns(uint){
        return voteMapping[candidate];
    }

    function resetVotes() external {
        for (uint i = 0; i < candidates.length; i++) {
            voteMapping[candidates[i]] = 0;
        }
    }
}