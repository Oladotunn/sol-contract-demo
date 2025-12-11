// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title SmartWallet
 * @dev Demonstrates core blockchain concepts:
 * - State management with mappings and variables
 * - Access control with owner pattern
 * - Secure fund handling with CEI pattern
 * - Event emission for transaction logging
 * - Payable functions and ETH transfers
 */
contract SmartWallet {
    // State Variables - stored permanently on blockchain
    address public owner;
    mapping(address => uint256) public balances;
    uint256 public totalDeposits;
    
    // Events - logged on blockchain for off-chain tracking
    event Deposit(address indexed user, uint256 amount, uint256 timestamp);
    event Withdrawal(address indexed user, uint256 amount, uint256 timestamp);
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);
    
    // Modifiers - reusable access control logic
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    modifier validAmount(uint256 amount) {
        require(amount > 0, "Amount must be greater than zero");
        _;
    }
    
    // Constructor - runs once during deployment
    constructor() {
        owner = msg.sender;
        emit OwnershipTransferred(address(0), owner);
    }
    
    /**
     * @dev Deposit ETH into the contract
     * Payable function - can receive ETH
     */
    function deposit() public payable validAmount(msg.value) {
        // Checks-Effects-Interactions Pattern (CEI)
        
        // CHECKS: Validate inputs (handled by modifier)
        
        // EFFECTS: Update state before external calls
        balances[msg.sender] += msg.value;
        totalDeposits += msg.value;
        
        // INTERACTIONS: Emit event (safe interaction)
        emit Deposit(msg.sender, msg.value, block.timestamp);
    }
    
    /**
     * @dev Withdraw ETH from user's balance
     * Demonstrates CEI pattern to prevent reentrancy
     */
    function withdraw(uint256 amount) public validAmount(amount) {
        // CHECKS: Validate conditions
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        // EFFECTS: Update state BEFORE transferring funds
        balances[msg.sender] -= amount;
        totalDeposits -= amount;
        
        // INTERACTIONS: External call comes last
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
        
        emit Withdrawal(msg.sender, amount, block.timestamp);
    }
    
    /**
     * @dev Emergency withdraw - only owner can withdraw all funds
     * Demonstrates access control
     */
    function emergencyWithdraw() public onlyOwner {
        uint256 contractBalance = address(this).balance;
        require(contractBalance > 0, "No funds to withdraw");
        
        (bool success, ) = owner.call{value: contractBalance}("");
        require(success, "Emergency withdrawal failed");
        
        emit Withdrawal(owner, contractBalance, block.timestamp);
    }
    /**
     * @dev Transfer ownership to new address
     * Demonstrates access control patterns
     */
    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "Invalid new owner address");
        
        address previousOwner = owner;
        owner = newOwner;
        
        emit OwnershipTransferred(previousOwner, newOwner);
    }
    
    // View Functions - read-only, no gas cost when called externally
    
    /**
     * @dev Get balance of specific user
     */
    function getBalance(address user) public view returns (uint256) {
        return balances[user];
    }
    
    /**
     * @dev Get caller's balance
     */
    function getMyBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
    
    /**
     * @dev Get contract's total ETH balance
     */
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
    
    /**
     * @dev Get contract information
     */
    function getContractInfo() public view returns (
        address contractOwner,
        uint256 contractBalance,
        uint256 totalDeposited,
        uint256 userBalance
    ) {
        return (
            owner,
            address(this).balance,
            totalDeposits,
            balances[msg.sender]
        );
    }
    
    // Fallback function - receives ETH sent directly to contract
    receive() external payable {
        balances[msg.sender] += msg.value;
        totalDeposits += msg.value;
        emit Deposit(msg.sender, msg.value, block.timestamp);
    }
}