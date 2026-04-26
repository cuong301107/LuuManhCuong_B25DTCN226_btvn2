use btvn25042026;
-- 1
-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' 
-- có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.

SELECT p.ProductID, p.ProductName, p.Price, p.Stock
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE c.CategoryName = 'Nước giải khát'
  AND p.Price BETWEEN 10000 AND 50000
  AND p.Stock > 0;
-- 2
-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".

SELECT CustomerID, CustomerName, Address, Phone
FROM Customers
WHERE CustomerName LIKE 'Nguyễn%'
   OR Address LIKE '%Hà Nội%';
-- 3
-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua,
--  Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua
--  mới nhất lên đầu.

SELECT o.OrderID, o.OrderDate, o.Status, c.CustomerName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
ORDER BY o.OrderDate DESC;
-- 4
-- Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn.
--  Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, 
--  Số lượng mua, Đơn giá.

SELECT c.CustomerName,
       o.OrderDate,
       p.ProductName,
       od.Quantity,
       od.UnitPrice
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.OrderID = OrderID;   
-- 5
-- Phòng Marketing cần danh sách những khách hàng chưa từng mua 
-- bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin 
-- của họ. 

SELECT c.CustomerID, c.CustomerName, c.Address, c.Phone
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
