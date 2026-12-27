// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title ClothingEscrow — 二手服装店托管合约（课程作业）
/// @notice 状态机：Listed → Funded → Shipped → Released；或 Funded/Shipped → Disputed → Released/Refunded；Listed → Cancelled。
contract ClothingEscrow {
    enum State { Listed, Funded, Shipped, Released, Disputed, Cancelled, Refunded }

    struct Item {
        address seller;
        address buyer;
        uint256 price;
        string title;
        State state;
    }

    mapping(uint256 => Item) public items;
    uint256 public nextId;
    /// 仲裁者地址（第三方 / 课程演示里的 arbitrator 账户），负责裁决争议。
    address public immutable arbitrator;

    event Listed(uint256 id, address seller, uint256 price, string title);
    event Funded(uint256 id, address buyer, uint256 amount);
    event Shipped(uint256 id);
    event Released(uint256 id, address seller, uint256 amount);
    event Disputed(uint256 id, address openedBy);
    event DisputeResolved(uint256 id, bool refunded, address to, uint256 amount);
    event Cancelled(uint256 id);

    constructor(address arbitrator_) {
        require(arbitrator_ != address(0), "arbitrator required");
        arbitrator = arbitrator_;
    }

    modifier onlyState(uint256 id, State expected) {
        require(items[id].state == expected, "wrong state");
        _;
    }

    function list(string calldata title, uint256 price) external returns (uint256 id) {
        require(price > 0, "price is zero");
        id = nextId++;
        items[id] = Item(msg.sender, address(0), price, title, State.Listed);
        emit Listed(id, msg.sender, price, title);
    }

    /// 卖家在尚未有人付款时撤下列表。
    function cancelListing(uint256 id) external onlyState(id, State.Listed) {
        Item storage it = items[id];
        require(msg.sender == it.seller, "only seller");
        it.state = State.Cancelled;
        emit Cancelled(id);
    }

    function fund(uint256 id) external payable onlyState(id, State.Listed) {
        Item storage it = items[id];
        require(msg.sender != it.seller, "seller cannot buy");
        require(msg.value == it.price, "wrong amount");
        it.buyer = msg.sender;
        it.state = State.Funded;
        emit Funded(id, msg.sender, msg.value);
    }

    function markShipped(uint256 id) external onlyState(id, State.Funded) {
        Item storage it = items[id];
        require(msg.sender == it.seller, "only seller after funding");
        it.state = State.Shipped;
        emit Shipped(id);
    }

    /// 买家确认收货，货款放给卖家。
    function confirmAndRelease(uint256 id) external onlyState(id, State.Shipped) {
        Item storage it = items[id];
        require(msg.sender == it.buyer, "only buyer after shipping");
        _setStateAndPay(id, it.seller, State.Released);
        emit Released(id, it.seller, it.price);
    }

    /// 买家或卖家在已付款后（发货前 / 发货后）发起争议：资金冻结在合约，由仲裁者裁决。
    function openDispute(uint256 id) external {
        Item storage it = items[id];
        require(msg.sender == it.buyer || msg.sender == it.seller, "not a party");
        require(it.state == State.Funded || it.state == State.Shipped, "cannot dispute now");
        it.state = State.Disputed;
        emit Disputed(id, msg.sender);
    }

    /// 仲裁者裁决争议：refundBuyer = true 退款给买家（Refunded），false 放款给卖家（Released）。
    function resolveDispute(uint256 id, bool refundBuyer) external onlyState(id, State.Disputed) {
        require(msg.sender == arbitrator, "only arbitrator");
        Item storage it = items[id];
        address to = refundBuyer ? it.buyer : it.seller;
        State next = refundBuyer ? State.Refunded : State.Released;
        _setStateAndPay(id, to, next);
        emit DisputeResolved(id, refundBuyer, to, it.price);
    }

    /// 先改状态再转账（checks-effects-interactions），转账失败则整体回滚。
    function _setStateAndPay(uint256 id, address to, State next) private {
        Item storage it = items[id];
        it.state = next;
        (bool ok, ) = payable(to).call{value: it.price}("");
        require(ok, "pay failed");
    }
}
