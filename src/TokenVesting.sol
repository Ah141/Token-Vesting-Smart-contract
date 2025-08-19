// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract TokenVesting{
    
ERC20 public token;
address public beneficiary;
uint256 public cliff;
uint256 public start;
uint256 public duration;
uint256 public interval;
uint256 public totalAmount;
uint256 public released;

constructor(
    ERC20 _token,
    address _beneficiary,
    uint256 _start,
    uint256 _cliffDurationInMonths,
    uint256 _totalVestingDurationInMonths,
    uint256 _amount
){
    token = _token;
    beneficiary = _beneficiary;
    start = _start;
    cliff = _start + (_cliffDurationInMonths * 30 days);
    duration = _totalVestingDurationInMonths * 30 days;
    totalAmount = _amount;
    interval = 30 days;
}

function release() public {
    require(block.timestamp >= cliff, "Cliff period not finished yet.");
    uint256 unreleased = releasableAmount();
    require(unreleased > 0, "No tokens are due for release");

    released+=unreleased;
    token.transfer(beneficiary, unreleased);
}

function releasableAmount() public view returns (uint256) {
    return vestedAmount() - released;
}

function vestedAmount() public view returns (uint256) {
    if(block.timestamp<cliff){
        return 0;
    }else if(block.timestamp >= start + duration){
        return totalAmount;
    }else {
        uint256 timeFromeSatrt = block.timestamp - start;
        uint256 totalIntervals = timeFromeSatrt / interval;
        uint256 totalVesstingIntervals = duration / interval;
        return totalAmount * totalIntervals / totalVesstingIntervals;
    }
}


}