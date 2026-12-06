/// Try it editörünün örnek veritabanı (derslerdeki tablolar).
abstract final class SandboxSeed {
  static const List<String> statements = [
    'CREATE TABLE Customers ('
        'CustomerID INTEGER PRIMARY KEY, '
        'CustomerName TEXT NOT NULL, '
        'City TEXT, '
        'Country TEXT, '
        'Phone TEXT)',
    "INSERT INTO Customers (CustomerID, CustomerName, City, Country, Phone) VALUES "
        "(1, 'Ayşe Yılmaz', 'Ankara', 'Turkey', '0312 555 0101'), "
        "(2, 'Mehmet Demir', 'Istanbul', 'Turkey', '0212 555 0102'), "
        "(3, 'Elif Kaya', 'Izmir', 'Turkey', NULL), "
        "(4, 'Can Öztürk', 'Istanbul', 'Turkey', '0212 555 0104'), "
        "(5, 'Zeynep Arslan', 'Ankara', 'Turkey', NULL), "
        "(6, 'Burak Şahin', 'Bursa', 'Turkey', '0224 555 0106'), "
        "(7, 'Anna Schmidt', 'Berlin', 'Germany', '030 555 0107'), "
        "(8, 'Lukas Weber', 'Munich', 'Germany', NULL), "
        "(9, 'Claire Dubois', 'Paris', 'France', '01 55 55 01 09'), "
        "(10, 'Oliver Smith', 'London', 'UK', '020 5555 0110'), "
        "(11, 'Emma Brown', 'Manchester', 'UK', NULL), "
        "(12, 'John Miller', 'New York', 'USA', '212 555 0112'), "
        "(13, 'Sarah Davis', 'Chicago', 'USA', '312 555 0113')",
    'CREATE TABLE Suppliers ('
        'SupplierID INTEGER PRIMARY KEY, '
        'SupplierName TEXT NOT NULL, '
        'City TEXT)',
    "INSERT INTO Suppliers (SupplierID, SupplierName, City) VALUES "
        "(1, 'Anadolu Gıda', 'Istanbul'), "
        "(2, 'Berlin Tech', 'Berlin'), "
        "(3, 'Paris Épicerie', 'Paris'), "
        "(4, 'Ege Tarım', 'Izmir')",
    'CREATE TABLE Products ('
        'ProductID INTEGER PRIMARY KEY, '
        'ProductName TEXT NOT NULL, '
        'Price REAL)',
    "INSERT INTO Products (ProductID, ProductName, Price) VALUES "
        "(1, 'Zeytinyağı', 180.50), "
        "(2, 'Çay', 95.00), "
        "(3, 'Kahve', 210.00), "
        "(4, 'Bal', 320.75), "
        "(5, 'Peynir', 150.00), "
        "(6, 'Zeytin', 85.25), "
        "(7, 'Fındık', 275.00), "
        "(8, 'Lokum', 60.00)",
    'CREATE TABLE Orders ('
        'OrderID INTEGER PRIMARY KEY, '
        'CustomerID INTEGER NOT NULL, '
        'OrderDate TEXT, '
        'Amount REAL, '
        'FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID))',
    "INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount) VALUES "
        "(1, 1, '2026-01-12', 450.00), "
        "(2, 2, '2026-01-20', 120.50), "
        "(3, 1, '2026-02-03', 980.00), "
        "(4, 4, '2026-02-14', 310.25), "
        "(5, 7, '2026-02-28', 75.00), "
        "(6, 10, '2026-03-05', 560.00), "
        "(7, 12, '2026-03-18', 215.40), "
        "(8, 2, '2026-04-02', 640.00), "
        "(9, 9, '2026-04-21', 130.00), "
        "(10, 6, '2026-05-09', 399.99)",
    'CREATE TABLE Accounts ('
        'AccountID INTEGER PRIMARY KEY, '
        'Balance REAL NOT NULL)',
    'INSERT INTO Accounts (AccountID, Balance) VALUES (1, 500), (2, 300)',
  ];
}
