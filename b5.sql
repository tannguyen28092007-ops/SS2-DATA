CREATE TABLE wallets (
    walletid INT PRIMARY KEY AUTO_INCREMENT,
    customerid INT NOT NULL UNIQUE,
    balance DECIMAL(19, 4) DEFAULT 0.0000,
    status VARCHAR(20) DEFAULT 'active',
    CONSTRAINT chk_balance_non_negative CHECK (balance >= 0),
    CONSTRAINT fk_user_wallet FOREIGN KEY (customerid) REFERENCES users(customerid)
);

CREATE TABLE transactions (
    transactionid INT PRIMARY KEY AUTO_INCREMENT,
    walletid INT NOT NULL,
    transactiontype VARCHAR(20) NOT NULL,
    amount DECIMAL(19, 4) NOT NULL CHECK (amount > 0),
    transactiondate DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_wallet_transaction FOREIGN KEY (walletid) REFERENCES wallets(walletid)
);