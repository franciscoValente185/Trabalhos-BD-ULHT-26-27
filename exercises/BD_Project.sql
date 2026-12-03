USE ULHT_DB26;
GO

CREATE SCHEMA [SGD];

CREATE TABLE [SGD].Document (
    DocumentID INT PRIMARY KEY,
    Description VARCHAR(255) NOT NULL,
    CreationDate DATETIME NOT NULL,
    InsertionDate DATETIME NOT NULL DEFAULT GETDATE(),
    PhysicalArchive VARCHAR(50) NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',

    CONSTRAINT CK_CreationDate CHECK (CreationDate = '2020-01-01'),  

    OUID INT NOT NULL,
    FOREIGN KEY (OUID) REFERENCES [SGD].OrganicUnit(OUID),
    DocumentTypeID INT NOT NULL,
    FOREIGN KEY (DocumentTypeID) REFERENCES [SGD].DocumentType(DocumentTypeID)

);

CREATE TABLE [SGD].DocumentType (
    DocumentTypeID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL UNIQUE,
);



CREATE TABLE [SGD].Reciept (
    DocumentID INT PRIMARY KEY, FOREIGN KEY (DocumentID) REFERENCES [SGD].Document(DocumentID),
    BuyerNIPC CHAR(9) NOT NULL,
    SellerNIPC CHAR(9) NOT NULL,
    ReceiptDate DATE NOT NULL,
    Value DECIMAL(10, 2) NOT NULL,

    CONSTRAINT CK_NoConflictsNIPC CHECK (BuyerNIPC <> SellerNIPC),
    CONSTRAINT CK_Value CHECK (Value > 0)
);

CREATE TABLE [SGD].OrganicUnit (
    OUID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL UNIQUE,
);

CREATE 