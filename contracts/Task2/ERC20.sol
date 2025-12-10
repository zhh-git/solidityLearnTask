// SPDX-License-Identifier: MIT
pragma solidity ^0.8.21;

import "../Task2/IERC20.sol";

contract ERC20 is IERC20{

    string public name; //代币名称

    string public symbol; // 代币符号

    uint256 private _totalSupply;//总供应量

    uint8 public decimals; //小数位数

    mapping(address => uint256) public _balanceOf; //账户余额

    mapping(address => mapping(address => uint256)) public _allowance; //授权额度

    constructor(string memory name_, string memory symbol_, uint8 _decimals){
        name = name_;
        symbol = symbol_;
        decimals = _decimals;
    }

  /**
     * @dev 返回代币总供给.
     */
    function totalSupply() external view override returns (uint256) {
        return _totalSupply;
    }

    /**
     * @dev 返回账户`account`所持有的代币数.
     */
    function balanceOf(address account) external override view returns (uint256) {
        return _balanceOf[account];
    }

    /**
     * @dev 转账 `amount` 单位代币，从调用者账户到另一账户 `to`.
     *
     * 如果成功，返回 `true`.
     *
     * 释放 {Transfer} 事件.
     */
    function transfer(address to, uint256 amount) external override returns (bool) {
        uint256 senderBalance = _balanceOf[msg.sender];
        require(senderBalance >= amount, "ERC20: transfer amount exceeds allowance");
        require(to != address(0), "ERC20: transfer to the zero address");
        _balanceOf[msg.sender] = senderBalance - amount;
        _balanceOf[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }

    /**
     * @dev 返回`owner`账户授权给`spender`账户的额度，默认为0。
     *
     * 当{approve} 或 {transferFrom} 被调用时，`allowance`会改变.
     */
    function allowance(address owner, address spender) external override view returns (uint256) {
        return _allowance[owner][spender];
    }

    /**
     * @dev 调用者账户给`spender`账户授权 `amount`数量代币。
     *
     * 如果成功，返回 `true`.
     *
     * 释放 {Approval} 事件.
     */
    function approve(address spender, uint256 amount) external override returns (bool) {
        require(spender != address(0), "ERC20: transfer to the zero address");
        _allowance[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    /**
     * @dev 通过授权机制，从`from`账户向`to`账户转账`amount`数量代币。转账的部分会从调用者的`allowance`中扣除。
     *
     * 如果成功，返回 `true`.
     *
     * 释放 {Transfer} 事件.
     */
    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) external override returns (bool) {
        uint256 currentAllowance =  _allowance[from][msg.sender];
        require(currentAllowance >= amount, "ERC20: transfer amount exceeds allowance");        
        require(_balanceOf[from] >= amount, "ERC20: transfer amount exceeds allowance");
        require(to != address(0), "ERC20: transfer to the zero address");
        _allowance[from][msg.sender] = currentAllowance - amount;
        _balanceOf[from] -= amount;
        _balanceOf[to] += amount;
        emit Transfer(from, to, amount);
        return true;        
    }

    //铸币
    function mint(uint amount) external {
        _balanceOf[msg.sender] += amount;
        _totalSupply += amount;
        emit Transfer(address(0), msg.sender, amount);
    }

}