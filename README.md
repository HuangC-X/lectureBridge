# My Monday Practice Steps — Second-hand Clothing Online Superstore

Name: HuangChenxuan

> **Submission status (2026-12-27):** this file is still a draft. Every `[Screenshot N: …]` line is a text placeholder — no screenshot images are committed yet. Sections 1–7 only cover part of the Monday tasks; the remaining tasks are not written up yet. See the checklist at the end of this file before submitting.

In this document I write the steps I follow in the software and websites.
For every part I write: first I open, then I click, then I take a screenshot.
The screenshot is my proof. Under every screenshot I write one or two sentences in my own words.

## 1. Polar — I create a Lightning network

First, I open Polar on my computer.
Then I click **Create a new network**.
I write the network name. I do not use Alice and Bob. I use the roles in my project: **buyer**, **seller** and **arbitrator**.
Then I add one Bitcoin node and two Lightning nodes.
Then I click **Start** and I wait until all nodes are green.

[Screenshot 1: Polar network, all nodes are running]

Then I click the Bitcoin node.
Then I click **Mine blocks** and I mine 6 blocks.
I look at the block height and the balance. They change after mining.

[Screenshot 2: block height and balance after mining]

Then I click the buyer Lightning node.
Then I click **Open channel** and I choose the seller node.
I write the channel amount and I click **Open**.
Then I mine 6 blocks again, so the channel becomes active.

[Screenshot 3: Lightning channel is open]

Then I go to the seller node and I click **Create invoice**.
I write 1000 satoshis, because this is like a small delivery fee in my shop.
Then I go to the buyer node, I paste the invoice, and I click **Pay**.
I see the payment is successful.

[Screenshot 4: Lightning payment successful]

My words: Polar is good for me because I can see the nodes and channels. In my shop, the buyer can pay a small fee by Lightning, and the big money stays in escrow.

## 2. Electrum — I make a 2-of-3 multisig wallet and use Coin Control

First, I open Electrum.
Then I click **Create wallet** and I choose **Multi-signature wallet**.
I choose **2 of 3**, because in my shop the buyer, the seller and the arbitrator must agree.
Then I add the three master public keys. One key is from the buyer, one key is from the seller, and one key is from the arbitrator.
Then I click **Next** until the wallet is created.

[Screenshot 1: multisig wallet created]

Then I click **Receive** and I copy my address.
I send BTC to this address from my Polar Bitcoin node.
Then I wait for one block and I look at **History**. I see my money.

[Screenshot 2: Electrum balance and history]

Then I click the **Coins** tab at the top.
Here I see my UTXOs. One UTXO is one piece of my money.
I can choose which UTXO I use. This is coin control, and it helps my privacy because I do not mix all my money together.

[Screenshot 3: Coins tab with UTXO list]

Then I click **Send**. I write the seller address and the amount.
I click **Sign**. Then the second person also signs, because we need 2 of 3.
Then I click **Broadcast**.

[Screenshot 4: signed multisig transaction]

My words: Multisig is important for my shop. The seller cannot take the money alone, and the buyer cannot take the money back alone. Two people must agree.

## 3. BTC RPC Explorer — I look at blocks and transactions

First, I start my local Bitcoin node.
Then I open the browser and I go to BTC RPC Explorer on localhost.
On the first page I see the latest blocks and the block height.

[Screenshot 1: BTC RPC Explorer homepage]

Then I click one block.
I see the block hash, the time and the transactions inside the block.

[Screenshot 2: block page]

Then I copy my payment txid from Electrum.
I paste the txid into the search box and I click search.
I see my transaction, the amount and the confirmations.

[Screenshot 3: my transaction page]

My words: The explorer helps me check the chain state. I do not only trust the wallet screen; I can see the block and the transaction myself.

## 4. Alby — I pay a Lightning invoice in the browser

First, I install the Alby extension in my browser.
Then I click the Alby icon and I connect my Polar LND node. I copy the REST host and the admin macaroon from Polar.
Then I create an invoice for 1000 satoshis.
Then I click **Pay** and I confirm.
I see the message that the payment is successful.

[Screenshot: Alby payment successful]

My words: Alby is easy for a normal user. In my shop, a buyer can pay a small fee in the browser, like paying on a normal website.

## 5. TradingView — my paper trading

First, I open TradingView in the browser and I log in to my account.
Then I open **Paper Trading** and I reset my account to 10,000 USD.
Then I search **BTCUSD**.

First, I look at the **1D** chart. I draw horizontal lines at the liquidity zones, where price stopped many times.
I also draw the trend line.

[Screenshot 1: BTCUSD 1D with my zones]

Then I change to the **1H** chart. I mark the zones again and I check the trend direction.

[Screenshot 2: BTCUSD 1H]

Then I change to the **5m** chart. I add the **Alligator** indicator and the **RSI** indicator.
My rule is simple: I buy when price bounces from my 1H support zone and RSI turns up. I close when price touches the Alligator lines or my stop loss.
I place market orders by this rule. I take a screenshot for my entry and my exit.

[Screenshot 3: 5m entry with Alligator and RSI]
[Screenshot 4: 5m exit]

At the end, I open my account history. I see my final balance and my profit or loss.

[Screenshot 5: final paper trading account]

My words: My risk rule is more important than my entry. I use small position size, I stop when my loss is too big, and I do not trade when I do not understand the market.

## 6. Web3 shop page — I use the escrow contract

First, I open my second-hand clothing shop page in the browser.
Then I click **Connect Wallet** and I choose my wallet.

[Screenshot 1: wallet connected]

Then I write the item name, for example "Vintage denim jacket", and the price.
Then I click **List item** and I confirm in the wallet.

[Screenshot 2: item listed]

Then I change to the buyer wallet.
I click **Pay escrow** and I confirm. The page shows the state **Funded**. The money is in the contract, not in the seller wallet.

[Screenshot 3: escrow funded]

Then the seller clicks **Mark shipped**.
Then the buyer clicks **Confirm delivery**.
The contract sends the money to the seller and the page shows **Released**.

[Screenshot 4: escrow released]

My words: The escrow contract is the cashier in my shop. The buyer is safe before delivery, and the seller is safe after delivery.

Note: the browser shop page used in these steps is not in this repository yet (only the deployment scripts and logs are here). The contract in `contracts/ClothingEscrow.sol` also has `cancelListing` (seller, before anyone pays), `openDispute` (buyer or seller, after payment) and `resolveDispute` (only the arbitrator set in the constructor), so a party who stops responding no longer locks the ETH forever.

## 7. IPFS — I pin my document

First, I open IPFS Desktop.
Then I click **Import** and I choose my document file.
IPFS gives me a CID. The CID is the address of my file content.
Then I click **Pin**, so my file stays available.

[Screenshot: IPFS CID and pinned file]

My words: IPFS is good for my shop page and documents. If one server stops, the file can still come from another node.

## My conclusion

In these steps I learn one main idea: first I check the state, then I act, then I check again.
Polar shows me the network, Electrum shows me my coins, the explorer shows me the blocks, and the escrow contract shows me the trade state.
For my second-hand clothing superstore, this is the trust system: escrow for money, multisig for disputes, Lightning for small fees, and IPFS for documents.

## Before submission — missing items

- [ ] Replace every `[Screenshot N: …]` placeholder with the real screenshot image and number the figures.
- [ ] Write up the Monday tasks that are not covered by sections 1–7.
- [ ] Add the browser storefront page (Connect Wallet / List item / Pay escrow / Mark shipped / Confirm delivery) to the repository, or link to it.
- [ ] Add a build setup (Foundry `foundry.toml` or Hardhat config + `package.json`) so `contracts/ClothingEscrow.sol` can be compiled from a clean clone, plus at least one test for the escrow happy path and the dispute path.
- [ ] Add the missing logs for the sections that describe steps without a log file, and fix the Electrum vs Bitcoin Core mismatch in section 2.
- [ ] Add clickable proof links (txids, addresses, IPFS CID, commit URLs) next to the relevant steps.
- [ ] Confirm the submission link is the correct, own document rather than a read-only document owned by someone else.

## License

MIT (see `LICENSE`). The escrow contract `contracts/ClothingEscrow.sol` is built on the steps in this document.
