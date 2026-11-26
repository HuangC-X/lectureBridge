// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract ClothingEscrow {
    enum State { Listed, Funded, Shipped, Released, Disputed }
    struct Item { address seller; address buyer; uint256 price; string title; State state; }
    mapping(uint256 => Item) public items;
    uint256 public nextId;
    event Listed(uint256 id, address seller, uint256 price, string title);
    event Funded(uint256 id, address buyer, uint256 amount);
    event Shipped(uint256 id);
    event Released(uint256 id, address seller, uint256 amount);
    function list(string calldata title, uint256 price) external returns (uint256 id) {
        id = nextId++;
        items[id] = Item(msg.sender, address(0), price, title, State.Listed);
        emit Listed(id, msg.sender, price, title);
    }
    function fund(uint256 id) external payable {
        Item storage it = items[id];
        require(it.state == State.Listed, "not listed");
        require(msg.value == it.price, "wrong amount");
        it.buyer = msg.sender; it.state = State.Funded;
        emit Funded(id, msg.sender, msg.value);
    }
    function markShipped(uint256 id) external {
        Item storage it = items[id];
        require(msg.sender == it.seller && it.state == State.Funded, "only seller after funding");
        it.state = State.Shipped; emit Shipped(id);
    }
    function confirmAndRelease(uint256 id) external {
        Item storage it = items[id];
        require(msg.sender == it.buyer && it.state == State.Shipped, "only buyer after shipping");
        it.state = State.Released;
        (bool ok, ) = it.seller.call{value: it.price}("");
        require(ok, "pay failed");
        emit Released(id, it.seller, it.price);
    }
}
