// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/**
 * @title PublicMintToken
 * @dev An ERC20 token where each wallet can mint a fixed amount of tokens once.
 */
contract PublicMintToken is ERC20 {
    // Track addresses that have already minted
    mapping(address => bool) public hasMinted;

    constructor() ERC20("Public Mint Token", "PMT") {}

    /**
     * @dev Public function that allows each wallet to mint tokens only once.
     */
    function mint() public {
        require(!hasMinted[msg.sender], "You have already minted.");
        
        uint256 amount = 100000 * 10 ** decimals();
        _mint(msg.sender, amount);

        hasMinted[msg.sender] = true;
    }
}