// SPDX-License-Identifier: MIT
pragma solidity ^0.8.21;

import "@openzeppelin/contracts/access/Ownable.sol";

contract BeggingContract is Ownable {

    event Donation(address from, uint amount);

    mapping(address => uint256) private donateRecord;// 记录每个捐赠者的捐赠金额

    address[] private _donateAddr; //存储所有捐赠者的地址

    mapping(address => bool) private donateMap;// 记录每个捐赠者是否已经存在了

    uint256 private donateStartTime;// 捐赠开始时间 时间戳 秒
    uint256 private donateEndTime; //捐赠结束时间

    struct DonateInfo {
        address donateAddr;
        uint256 amount;
    }

    constructor(uint256 donateStartTime_, uint256 donateEndTime_) Ownable(msg.sender) {
        donateStartTime = donateStartTime_;
        donateEndTime = donateEndTime_;
    }

    //时间请求的限制
    modifier onlyTimeRange() {
        uint256 nowTime = block.timestamp;
        require(nowTime >= donateStartTime && nowTime <= donateEndTime, "Donation is not available now out of time range");
        _;
    }

    function donate() external payable onlyTimeRange {
        require(msg.value != 0, "not donate 0");
        donateRecord[msg.sender] += msg.value;
        if (!donateMap[msg.sender]) {
            donateMap[msg.sender] = true;
            _donateAddr.push(msg.sender);
        }
        emit Donation(msg.sender, msg.value);
    } 

    function withdraw() external payable onlyOwner {
        uint balance = address(this).balance;
        require(balance != 0, "no balance");
        payable(msg.sender).transfer(balance);
    }

    //查询某个地址的捐赠的金额
    function getDonation(address donateAddr) external view returns(uint256) {
        return donateRecord[donateAddr];
    } 

    //排行榜
    function rankingList() external view returns(address[] memory) {
        require(_donateAddr.length > 0, "no people donate");
        DonateInfo[] memory donateInfos = new DonateInfo[](_donateAddr.length);
        //先将mapping转换成结构体
        for (uint256 i = 0; i < _donateAddr.length; i++) {
           uint256 amount = donateRecord[_donateAddr[i]];
           donateInfos[i] = DonateInfo(_donateAddr[i], amount);
        }
        
        //排序
        for (uint256 i = 0; i < donateInfos.length; i++) {
            for (uint256 j = i + 1; j < donateInfos.length; j++) {
                if (donateInfos[i].amount < donateInfos[j].amount) {
                    (donateInfos[i], donateInfos[j]) = (donateInfos[j], donateInfos[i]);
                }
            }
        }
        //前三名的
        address[] memory addrDonate = new address[](3);
        for (uint256 i = 0; i < _donateAddr.length; i++) {
            addrDonate[i] = donateInfos[i].donateAddr;
            if (i > 2) {
                //只存三个地址，其他的跳出
                break;
            }
        }
        return addrDonate;
    }




}