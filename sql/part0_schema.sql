CREATE TABLE Branch (
    BranchID   INTEGER      PRIMARY KEY,
    BranchName VARCHAR(60)  NOT NULL UNIQUE,
    City       VARCHAR(40)  NOT NULL,
    Address    VARCHAR(120) NOT NULL,
    Phone      VARCHAR(20)  NOT NULL,
    OpenedDate DATE         NOT NULL
);

CREATE TABLE JobPosition (
    PositionID INTEGER       PRIMARY KEY,
    Title      VARCHAR(50)   NOT NULL UNIQUE,
    BaseSalary NUMERIC(10,2) NOT NULL CHECK (BaseSalary > 0)
);

CREATE TABLE Employee (
    EmployeeID INTEGER       PRIMARY KEY,
    FirstName  VARCHAR(40)   NOT NULL,
    LastName   VARCHAR(40)   NOT NULL,
    PositionID INTEGER       NOT NULL REFERENCES JobPosition(PositionID),
    BranchID   INTEGER       NOT NULL REFERENCES Branch(BranchID),
    HireDate   DATE          NOT NULL,
    Salary     NUMERIC(10,2) NOT NULL CHECK (Salary > 0),
    Phone      VARCHAR(20)   NOT NULL,
    Email      VARCHAR(80)   NOT NULL UNIQUE
);

CREATE TABLE Customer (
    CustomerID       INTEGER      PRIMARY KEY,
    FirstName        VARCHAR(40)  NOT NULL,
    LastName         VARCHAR(40)  NOT NULL,
    IIN              CHAR(12)     NOT NULL UNIQUE,
    DateOfBirth      DATE         NOT NULL,
    City             VARCHAR(40)  NOT NULL,
    Address          VARCHAR(120) NOT NULL,
    Phone            VARCHAR(20)  NOT NULL,
    Email            VARCHAR(80)  UNIQUE,
    RegistrationDate DATE         NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT chk_customer_dob CHECK (DateOfBirth < CURRENT_DATE)
);

CREATE TABLE AccountType (
    AccountTypeID INTEGER       PRIMARY KEY,
    TypeName      VARCHAR(40)   NOT NULL UNIQUE,
    InterestRate  NUMERIC(5,2)  NOT NULL CHECK (InterestRate >= 0),
    MinBalance    NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (MinBalance >= 0)
);

CREATE TABLE Account (
    AccountNumber VARCHAR(20)   PRIMARY KEY,
    CustomerID    INTEGER       NOT NULL REFERENCES Customer(CustomerID),
    BranchID      INTEGER       NOT NULL REFERENCES Branch(BranchID),
    AccountTypeID INTEGER       NOT NULL REFERENCES AccountType(AccountTypeID),
    Balance       NUMERIC(14,2) NOT NULL DEFAULT 0,
    Currency      CHAR(3)       NOT NULL DEFAULT 'KZT',
    OpenDate      DATE          NOT NULL,
    Status        VARCHAR(10)   NOT NULL DEFAULT 'active',
    CONSTRAINT chk_account_status CHECK (Status IN ('active','blocked','closed'))
);

CREATE TABLE CardType (
    CardTypeID    INTEGER      PRIMARY KEY,
    TypeName      VARCHAR(40)  NOT NULL UNIQUE,
    PaymentSystem VARCHAR(20)  NOT NULL,
    AnnualFee     NUMERIC(8,2) NOT NULL CHECK (AnnualFee >= 0)
);

CREATE TABLE Card (
    CardNumber    CHAR(16)    PRIMARY KEY,
    AccountNumber VARCHAR(20) NOT NULL REFERENCES Account(AccountNumber),
    CardTypeID    INTEGER     NOT NULL REFERENCES CardType(CardTypeID),
    IssueDate     DATE        NOT NULL,
    ExpireDate    DATE        NOT NULL,
    Status        VARCHAR(10) NOT NULL DEFAULT 'active',
    CONSTRAINT chk_card_dates  CHECK (ExpireDate > IssueDate),
    CONSTRAINT chk_card_status CHECK (Status IN ('active','blocked','expired'))
);

CREATE TABLE ATM (
    ATMID       INTEGER      PRIMARY KEY,
    BranchID    INTEGER      NOT NULL REFERENCES Branch(BranchID),
    Location    VARCHAR(120) NOT NULL,
    City        VARCHAR(40)  NOT NULL,
    InstallDate DATE         NOT NULL,
    Status      VARCHAR(15)  NOT NULL DEFAULT 'working',
    CONSTRAINT chk_atm_status CHECK (Status IN ('working','out of service'))
);

CREATE TABLE TransactionType (
    TransactionTypeID INTEGER     PRIMARY KEY,
    TypeName          VARCHAR(40) NOT NULL UNIQUE,
    Direction         VARCHAR(6)  NOT NULL,
    CONSTRAINT chk_txn_direction CHECK (Direction IN ('credit','debit'))
);

CREATE TABLE Transaction (
    TransactionID     INTEGER       PRIMARY KEY,
    AccountNumber     VARCHAR(20)   NOT NULL REFERENCES Account(AccountNumber),
    TransactionTypeID INTEGER       NOT NULL REFERENCES TransactionType(TransactionTypeID),
    ATMID             INTEGER       REFERENCES ATM(ATMID),
    EmployeeID        INTEGER       REFERENCES Employee(EmployeeID),
    Amount            NUMERIC(14,2) NOT NULL CHECK (Amount > 0),
    TxnTimestamp      TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Description       VARCHAR(150),
    CONSTRAINT chk_txn_channel CHECK (ATMID IS NULL OR EmployeeID IS NULL)
);

CREATE TABLE LoanType (
    LoanTypeID    INTEGER      PRIMARY KEY,
    TypeName      VARCHAR(40)  NOT NULL UNIQUE,
    InterestRate  NUMERIC(5,2) NOT NULL CHECK (InterestRate > 0),
    MaxTermMonths INTEGER      NOT NULL CHECK (MaxTermMonths > 0)
);

CREATE TABLE Loan (
    LoanID     INTEGER       PRIMARY KEY,
    LoanTypeID INTEGER       NOT NULL REFERENCES LoanType(LoanTypeID),
    BranchID   INTEGER       NOT NULL REFERENCES Branch(BranchID),
    Amount     NUMERIC(14,2) NOT NULL CHECK (Amount > 0),
    StartDate  DATE          NOT NULL,
    EndDate    DATE          NOT NULL,
    Status     VARCHAR(10)   NOT NULL DEFAULT 'active',
    CONSTRAINT chk_loan_dates  CHECK (EndDate > StartDate),
    CONSTRAINT chk_loan_status CHECK (Status IN ('active','closed','overdue'))
);

CREATE TABLE CustomerLoan (
    LoanID       INTEGER     NOT NULL REFERENCES Loan(LoanID),
    CustomerID   INTEGER     NOT NULL REFERENCES Customer(CustomerID),
    CustomerRole VARCHAR(15) NOT NULL,
    SignDate     DATE        NOT NULL,
    CONSTRAINT pk_customerloan PRIMARY KEY (LoanID, CustomerID),
    CONSTRAINT chk_cl_role CHECK (CustomerRole IN ('borrower','co-borrower','guarantor'))
);

CREATE TABLE LoanPayment (
    PaymentID     INTEGER       PRIMARY KEY,
    LoanID        INTEGER       NOT NULL REFERENCES Loan(LoanID),
    PaymentDate   DATE          NOT NULL,
    PrincipalPart NUMERIC(12,2) NOT NULL CHECK (PrincipalPart >= 0),
    InterestPart  NUMERIC(12,2) NOT NULL CHECK (InterestPart  >= 0),
    Status        VARCHAR(10)   NOT NULL DEFAULT 'paid',
    CONSTRAINT chk_payment_status CHECK (Status IN ('paid','pending','overdue'))
);

INSERT INTO Branch (BranchID, BranchName, City, Address, Phone, OpenedDate) VALUES
(1, 'Almaty Central',  'Almaty',    'Abay ave. 52',        '+7 727 250 1010', DATE '2005-04-12'),
(2, 'Astana Main',     'Astana',    'Turan ave. 18',       '+7 717 255 2020', DATE '2009-09-01'),
(3, 'Shymkent Branch', 'Shymkent',  'Tauke Khan ave. 105', '+7 725 253 3030', DATE '2014-06-23'),
(4, 'Karaganda Branch','Karaganda', 'Bukhar Zhyrau ave. 7','+7 721 256 4040', DATE '2018-02-15');

INSERT INTO JobPosition (PositionID, Title, BaseSalary) VALUES
(1, 'Teller',            350000.00),
(2, 'Loan Officer',      520000.00),
(3, 'Branch Manager',    900000.00),
(4, 'Security Officer',  400000.00),
(5, 'IT Administrator',  700000.00);

INSERT INTO Employee (EmployeeID, FirstName, LastName, PositionID, BranchID, HireDate, Salary, Phone, Email) VALUES
(1, 'Aigerim', 'Serikova',  1, 1, DATE '2019-03-04', 380000.00, '+7 701 111 2233', 'a.serikova@bank.kz'),
(2, 'Daniyar', 'Omarov',    2, 1, DATE '2017-11-20', 560000.00, '+7 701 222 3344', 'd.omarov@bank.kz'),
(3, 'Marat',   'Zhaksybek', 3, 2, DATE '2012-05-16', 980000.00, '+7 702 333 4455', 'm.zhaksybek@bank.kz'),
(4, 'Saltanat','Nurlanova', 1, 2, DATE '2021-08-02', 360000.00, '+7 702 444 5566', 's.nurlanova@bank.kz'),
(5, 'Ruslan',  'Kadyrov',   5, 3, DATE '2020-01-13', 730000.00, '+7 705 555 6677', 'r.kadyrov@bank.kz'),
(6, 'Zhanna',  'Ibrayeva',  2, 4, DATE '2022-04-25', 540000.00, '+7 705 666 7788', 'zh.ibrayeva@bank.kz');

INSERT INTO Customer (CustomerID, FirstName, LastName, IIN, DateOfBirth, City, Address, Phone, Email, RegistrationDate) VALUES
(1, 'Yelaman', 'Toleu', '000000000001', DATE '1999-03-12', 'Almaty', 'Demo address 1', '+7 700 000 0001', 'customer1@example.test',    DATE '2020-02-10'),
(2, 'Elzhas', 'Alinov', '000000000002', DATE '2000-07-25', 'Almaty', 'Demo address 2', '+7 700 000 0002', 'customer2@example.test',   DATE '2020-02-11'),
(3, 'Aliya', 'Baiseitova', '000000000003', DATE '1995-02-18', 'Astana', 'Demo address 3', '+7 700 000 0003', 'customer3@example.test',DATE '2021-06-05'),
(4, 'Nurlan', 'Sadykov', '000000000004', DATE '1988-09-30', 'Shymkent', 'Demo address 4', '+7 700 000 0004', 'customer4@example.test',  DATE '2019-11-19'),
(5, 'Gulnara', 'Amanova', '000000000005', DATE '1992-11-05', 'Karaganda', 'Demo address 5', '+7 700 000 0005', 'customer5@example.test',  DATE '2022-03-30'),
(6, 'Timur', 'Yesenov', '000000000006', DATE '1987-06-14', 'Astana', 'Demo address 6', '+7 700 000 0006', 'customer6@example.test',  DATE '2018-07-07');

INSERT INTO AccountType (AccountTypeID, TypeName, InterestRate, MinBalance) VALUES
(1, 'Current',        0.00,       0.00),
(2, 'Savings',        9.50,   50000.00),
(3, 'Term Deposit',  14.00,  200000.00),
(4, 'Salary',         1.00,       0.00);

INSERT INTO Account (AccountNumber, CustomerID, BranchID, AccountTypeID, Balance, Currency, OpenDate, Status) VALUES
('KZ11BANK0000000001', 1, 1, 1,   450000.00, 'KZT', DATE '2020-02-10', 'active'),
('KZ11BANK0000000002', 1, 1, 2,  1250000.00, 'KZT', DATE '2021-05-14', 'active'),
('KZ11BANK0000000003', 2, 1, 4,   310500.00, 'KZT', DATE '2020-02-11', 'active'),
('KZ11BANK0000000004', 3, 2, 1,    98000.00, 'KZT', DATE '2021-06-05', 'active'),
('KZ11BANK0000000005', 4, 3, 3,  3000000.00, 'KZT', DATE '2019-11-19', 'active'),
('KZ11BANK0000000006', 5, 4, 1,    15200.00, 'KZT', DATE '2022-03-30', 'blocked'),
('KZ11BANK0000000007', 6, 2, 2,   780000.00, 'KZT', DATE '2018-07-07', 'active'),
('KZ11BANK0000000008', 6, 2, 1,        0.00, 'KZT', DATE '2023-01-23', 'closed');

INSERT INTO CardType (CardTypeID, TypeName, PaymentSystem, AnnualFee) VALUES
(1, 'Visa Classic',       'Visa',       3000.00),
(2, 'Mastercard Gold',    'Mastercard', 9000.00),
(3, 'Visa Platinum',      'Visa',      20000.00),
(4, 'Mastercard Standard','Mastercard', 2500.00);

INSERT INTO Card (CardNumber, AccountNumber, CardTypeID, IssueDate, ExpireDate, Status) VALUES
('4400430011112221', 'KZ11BANK0000000001', 1, DATE '2023-02-01', DATE '2027-02-28', 'active'),
('5555220033334442', 'KZ11BANK0000000003', 2, DATE '2022-09-15', DATE '2026-09-30', 'active'),
('4400430055556663', 'KZ11BANK0000000004', 1, DATE '2021-06-10', DATE '2025-06-30', 'expired'),
('4400430077778884', 'KZ11BANK0000000005', 3, DATE '2024-01-20', DATE '2028-01-31', 'active'),
('5555220099990005', 'KZ11BANK0000000006', 4, DATE '2022-04-05', DATE '2026-04-30', 'blocked');

INSERT INTO ATM (ATMID, BranchID, Location, City, InstallDate, Status) VALUES
(1, 1, 'Dostyk Plaza shopping mall, 1st floor', 'Almaty',    DATE '2019-05-10', 'working'),
(2, 1, 'Abay ave. 52, branch hall',             'Almaty',    DATE '2018-03-22', 'working'),
(3, 2, 'Khan Shatyr shopping mall',             'Astana',    DATE '2020-10-01', 'working'),
(4, 3, 'Shymkent railway station',              'Shymkent',  DATE '2021-07-14', 'out of service'),
(5, 4, 'City Mall, ground floor',               'Karaganda', DATE '2022-02-28', 'working');

INSERT INTO TransactionType (TransactionTypeID, TypeName, Direction) VALUES
(1, 'Cash Deposit',    'credit'),
(2, 'Cash Withdrawal', 'debit'),
(3, 'Incoming Transfer','credit'),
(4, 'Outgoing Transfer','debit'),
(5, 'Utility Payment', 'debit');

INSERT INTO Transaction (TransactionID, AccountNumber, TransactionTypeID, ATMID, EmployeeID, Amount, TxnTimestamp, Description) VALUES
(1,  'KZ11BANK0000000001', 1, NULL, 1,  200000.00, TIMESTAMP '2025-01-14 10:12:00', 'Cash deposit at the branch'),
(2,  'KZ11BANK0000000001', 2, 1,    NULL, 50000.00, TIMESTAMP '2025-01-20 18:45:00', 'ATM withdrawal'),
(3,  'KZ11BANK0000000002', 3, NULL, NULL, 300000.00,TIMESTAMP '2025-02-03 09:00:00', 'Transfer from another bank'),
(4,  'KZ11BANK0000000003', 3, NULL, NULL, 310500.00,TIMESTAMP '2025-02-05 12:30:00', 'Salary payment'),
(5,  'KZ11BANK0000000003', 5, NULL, NULL,  18700.00,TIMESTAMP '2025-02-06 20:15:00', 'Electricity bill'),
(6,  'KZ11BANK0000000004', 2, 3,    NULL,  25000.00,TIMESTAMP '2025-02-11 14:05:00', 'ATM withdrawal'),
(7,  'KZ11BANK0000000005', 1, NULL, 4,   1000000.00,TIMESTAMP '2025-03-01 11:40:00', 'Deposit top-up'),
(8,  'KZ11BANK0000000006', 4, NULL, 6,     12000.00,TIMESTAMP '2025-03-08 16:20:00', 'Transfer to a card of another bank'),
(9,  'KZ11BANK0000000007', 1, 5,    NULL, 150000.00,TIMESTAMP '2025-03-15 13:55:00', 'Cash-in at the ATM'),
(10, 'KZ11BANK0000000007', 5, NULL, NULL,   9400.00,TIMESTAMP '2025-03-16 08:30:00', 'Mobile operator payment');

INSERT INTO LoanType (LoanTypeID, TypeName, InterestRate, MaxTermMonths) VALUES
(1, 'Mortgage',       11.50, 240),
(2, 'Car Loan',       17.00,  84),
(3, 'Consumer Loan',  23.90,  60),
(4, 'Business Loan',  15.75, 120);

INSERT INTO Loan (LoanID, LoanTypeID, BranchID, Amount, StartDate, EndDate, Status) VALUES
(1, 1, 1, 25000000.00, DATE '2021-04-01', DATE '2036-04-01', 'active'),
(2, 2, 2,  6500000.00, DATE '2023-02-15', DATE '2028-02-15', 'active'),
(3, 3, 3,   900000.00, DATE '2024-06-10', DATE '2026-06-10', 'overdue'),
(4, 4, 4, 12000000.00, DATE '2022-09-05', DATE '2027-09-05', 'active');

INSERT INTO CustomerLoan (LoanID, CustomerID, CustomerRole, SignDate) VALUES
(1, 1, 'borrower',    DATE '2021-04-01'),
(1, 2, 'co-borrower', DATE '2021-04-01'),
(2, 3, 'borrower',    DATE '2023-02-15'),
(3, 4, 'borrower',    DATE '2024-06-10'),
(3, 5, 'guarantor',   DATE '2024-06-10'),
(4, 6, 'borrower',    DATE '2022-09-05');

INSERT INTO LoanPayment (PaymentID, LoanID, PaymentDate, PrincipalPart, InterestPart, Status) VALUES
(1, 1, DATE '2025-01-01', 104000.00, 235000.00, 'paid'),
(2, 1, DATE '2025-02-01', 105000.00, 234000.00, 'paid'),
(3, 2, DATE '2025-01-15', 78000.00,   91000.00, 'paid'),
(4, 2, DATE '2025-02-15', 79000.00,   90000.00, 'paid'),
(5, 3, DATE '2025-01-10', 31000.00,   17900.00, 'overdue'),
(6, 4, DATE '2025-03-05', 180000.00, 156000.00, 'pending');
