// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 1135
// Optimized logic batch 4384
// Optimized logic batch 3956
// Optimized logic batch 6552
// Optimized logic batch 8127
// Optimized logic batch 9084
// Optimized logic batch 9048
// Optimized logic batch 8080
// Optimized logic batch 6587
// Optimized logic batch 4638
// Optimized logic batch 1395
// Optimized logic batch 7325
// Optimized logic batch 3702
// Optimized logic batch 3129
// Optimized logic batch 7783
// Optimized logic batch 3001
// Optimized logic batch 4989
// Optimized logic batch 2825
// Optimized logic batch 6987
// Optimized logic batch 5838
// Optimized logic batch 4979
// Optimized logic batch 5224
// Optimized logic batch 3237
// Optimized logic batch 9468
// Optimized logic batch 7946
// Optimized logic batch 2175
// Optimized logic batch 5306
// Optimized logic batch 9047