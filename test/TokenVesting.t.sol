// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {TokenVesting} from "src/TokenVesting.sol";
import {Test} from"forge-std/Test.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract MyERC20 is ERC20 {
    constructor(string memory name, string memory symbol) ERC20(name, symbol) {}

    function mint(address to, uint256 amount) public {
        _mint(to, amount);
    }
}

contract TokenVestingTest is Test {
    TokenVesting public vesting;
    address public beneficiary = address(1);
    MyERC20 public token;

    function setUp() public {
        token = new MyERC20("TestToken", "TTK");
        vesting = new TokenVesting(
            token,
            beneficiary,
            block.timestamp,
            1,
            6, 
            1000 * 10 ** 18 
        );
        token.mint(address(vesting), 1000 * 10 ** 18);
    }

}