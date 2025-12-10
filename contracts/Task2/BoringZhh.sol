// SPDX-License-Identifier: MIT
pragma solidity ^0.8.21;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";


contract BoringZhh is ERC721URIStorage {
    uint256 private MAX_APES = 10000; // 总量

    uint256 private _tokenIdCounter;

    string private _name;

    string private _symbol;

    constructor(string memory name_, string memory symbol_) ERC721(name_, symbol_) {
        _tokenIdCounter = 1;
    }

    //铸币
    function mintNFT(address to, string memory tokenURI_) external {
        require(_tokenIdCounter < MAX_APES, "tokenId out of range");
        uint256 tokenId = _tokenIdCounter; // tokenId
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, tokenURI_); // 关联元数据链接
        _tokenIdCounter++;
    } 

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        return super.tokenURI(tokenId);
    }

    // 查询下一个待铸造的NFT ID
    function getNextTokenId() external view returns (uint256) {
        return _tokenIdCounter;
    }

}