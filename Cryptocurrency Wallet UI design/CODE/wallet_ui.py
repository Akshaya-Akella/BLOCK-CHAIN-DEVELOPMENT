import tkinter as tk

class WalletUI:
    def __init__(self, root):
        self.root = root
        self.root.title("Crypto Wallet")

        self.balance_label = tk.Label(root, text="Balance: 10.0 BTC", font=("Arial", 14))
        self.balance_label.pack(pady=10)

        tk.Label(root, text="Send To Address:").pack()
        self.address_entry = tk.Entry(root, width=40)
        self.address_entry.pack()

        tk.Label(root, text="Amount:").pack()
        self.amount_entry = tk.Entry(root, width=20)
        self.amount_entry.pack()

        self.send_button = tk.Button(root, text="Send", command=self.send_crypto)
        self.send_button.pack(pady=10)

        self.history_label = tk.Label(root, text="Transaction History:\n- Sent 1 BTC to addr123", justify="left")
        self.history_label.pack(pady=10)

    def send_crypto(self):
        address = self.address_entry.get()
        amount = self.amount_entry.get()
        self.history_label.config(text=self.history_label.cget("text") + f"\n- Sent {amount} BTC to {address}")

root = tk.Tk()
app = WalletUI(root)
root.mainloop()