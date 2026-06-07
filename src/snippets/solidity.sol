// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Token {
  string public name;
  uint256 public totalSupply;

  constructor(string memory _name) {
    name = _name;
    totalSupply = 1_000_000;
  }

  function balanceOf(address addr) public view returns (uint256) {
    return addr.balance;
  }

  function transfer(address to, uint256 amount) public returns (bool) {
    require(amount > 0, "invalid amount");
    emit Transfer(msg.sender, to, amount);
    return true;
  }
}
