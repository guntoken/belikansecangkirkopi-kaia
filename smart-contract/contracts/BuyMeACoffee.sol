// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.9;

contract BuyMeACoffee {
    event NewCoffee(
        address indexed _sender,
        string name,
        string _message,
        uint256 _timestamp
    );

    address payable public owner;

    struct BuyCoffee {
        address sender;
        string name;
        uint timestamp;
        string message;
    }

    BuyCoffee[] public coffees;

    mapping(uint => BuyCoffee) public idToBuyCoffee;
    uint public coffeeId;

    constructor() {
        owner = payable(msg.sender);
    }

    function buyCoffee(string memory _name, string memory _message) public payable {
        require(msg.value > 0, "Tip must be greater than zero");

        coffeeId++;
        BuyCoffee storage coffee = idToBuyCoffee[coffeeId];
        coffee.message = _message;
        coffee.name = _name;
        coffee.sender = msg.sender;
        coffee.timestamp = block.timestamp;

        coffees.push(coffee);

        emit NewCoffee(msg.sender, _name, _message, block.timestamp);
    }

    function withdrawCoffeTips() public {
        require(owner == msg.sender, "Not owner");
        require(owner.send(address(this).balance));
    }

    function getAllCoffees() public view returns (BuyCoffee[] memory) {
        return coffees;
    }

    function getCoffeeCount() public view returns (uint) {
        return coffeeId;
    }
}