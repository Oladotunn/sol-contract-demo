# Deployment Instructions — Remix IDE & MetaMask

---

## **Step 1: Set Up MetaMask**

1. Install the MetaMask browser extension
   👉 [https://metamask.io](https://metamask.io)

2. Create a new wallet or import an existing one.

3. Switch to a testnet:

   * Click the network dropdown at the top.
   * Enable **Show Test Networks** in settings.
   * Select **Sepolia** or **Goerli**.

4. Get testnet ETH:

   * Sepolia faucet: [https://sepoliafaucet.com](https://sepoliafaucet.com)
   * Goerli faucet: [https://goerlifaucet.com](https://goerlifaucet.com)
   * Request test ETH (usually takes 1–2 minutes).

---

## **Step 2: Deploy Using Remix**

1. Visit: [https://remix.ethereum.org](https://remix.ethereum.org)

2. Create a new file named `SmartWallet.sol`.

3. Paste your smart contract code into the file.

4. Compile the contract:

   * Open **Solidity Compiler** (left sidebar).
   * Select compiler version **0.8.0 or higher**.
   * Click **Compile SmartWallet.sol**.
   * Wait for the green checkmark.

5. Open **Deploy & Run Transactions**.

6. Set environment to **Injected Provider – MetaMask**.

   * MetaMask will prompt for connection.
   * Select your wallet and confirm.
   * Ensure you are still on the correct testnet.

7. Under **Contract**, select **SmartWallet**.

8. Click **Deploy**.

   * MetaMask will show a gas confirmation popup.
   * Review details → Click **Confirm**.
   * Deployment usually takes 10–30 seconds.

9. Once deployed, the contract will appear under **Deployed Contracts**.

---

## **Step 3: Interact With the Contract**

### **Orange Buttons (Write Functions – Costs Gas)**

* **deposit** — Enter ETH in the **VALUE** field at the top.
* **withdraw** — Enter amount in **Wei**.
* **emergencyWithdraw** — Owner-only; withdraws all funds.
* **transferOwnership** — Set new owner address.

### **Blue Buttons (Read Functions – Free)**

* **owner** — Shows current owner address.
* **balances** — Enter user address to check balance.
* **totalDeposits** — Shows total ETH deposited.
* **getBalance** — Check any address balance.
* **getMyBalance** — Shows your own balance.
* **getContractBalance** — Total ETH stored in contract.
* **getContractInfo** — Returns all key info at once.

---

## **Step 4: Testing Workflow**

### **1. Deposit ETH**

* Enter `0.01` in **VALUE** field.
* Select **Ether** from dropdown.
* Click **deposit**.
* Confirm in MetaMask.

### **2. Check Balance**

* Click **getMyBalance**.
* Returned value will be in **Wei**.

### **3. Withdraw ETH**

* Convert ETH → Wei:
  `1 ETH = 10^18 Wei`
* Example:
  `0.005 ETH = 5000000000000000 Wei`
* Enter that into **withdraw**, then confirm.

### **4. View Events**

* Open the Remix terminal (bottom).
* Click any transaction.
* Expand **logs** to see emitted events:

  * Deposit events
  * Withdrawal events

---

## **Important Notes**

* Always test on **Sepolia** or **Goerli** before mainnet.
* **Never share private keys**.
* Gas fees vary with network congestion.
* **Read/view functions are free**.
* **Write functions cost gas and require MetaMask confirmation**.
* Save your **contract address** after deployment.
* To re-interact with a deployed contract:

  1. Go to **Deploy & Run**
  2. Paste contract address in **At Address** field
  3. Click **At Address**

---

## **Verification (Optional)**

To verify the contract on Etherscan:

1. Visit the correct testnet Etherscan
   * Sepolia: [https://sepolia.etherscan.io](https://sepolia.etherscan.io)
2. Search your contract address.
3. Go to **Contract → Verify and Publish**.
4. Select the same compiler version used in Remix.
5. Paste your contract code.
6. Submit.

