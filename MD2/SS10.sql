-- tao CSDL
 CREATE DATABASE InventoryManagement;
 USE InventoryManagement;
 -- Tao 2 bang
 CREATE TABLE Products(
 productID INT PRIMARY KEY AUTO_INCREMENT,
 productName VARCHAR(100),
 quantity INT
 );
 CREATE TABLE InventoryChages(
 ChageID INT PRIMARY KEY AUTO_INCREMENT,
 productID INT NOT NULL,
 oldQuantity INT,
 newQuantity INT,
 chageDATE DATETIME DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (productID) REFERENCES Products(productID)
 );
 -- Them du lieu products
 INSERT INTO Products(productName,quantity) VALUES
 ('Iphone',10),
 ('Ipad',5),
 ('Mac',15);
 SELECT * FROM Products;
 -- Tao trigger cap nhat so luowng trong bang products moi khi update inventorychage
 DELIMITER $$
 CREATE TRIGGER tr_AfterProductUpdate
 AFTER UPDATE 
 ON Products
 FOR EACH ROW
 BEGIN
  -- Thay doi thong tin inventotyChage neu so luong quantity trong product duoc update
  IF OLD.quantity<>NEW.quantity THEN
  INSERT INTO InventoryChages(productID,oldQuantity,newQuantity,chageDATE) VALUES
  (OLD.productID,OLD.quantity,NEW.quantity,NOW());
  END IF;
  END $$
  
  DELIMITER ;
  -- Update products
  UPDATE Products SET quantity = 5 WHERE productID = 1;
  

 
 
 
 
