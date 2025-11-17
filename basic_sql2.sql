--Student 6704029114
--Student นายศุภวิชญ์ หาญมนตรี

-- *********แบบฝึกหัด Basic Query #2 ***************
 
 --1. จงแสดงรหัสสินค้า ชื่อสินค้า ราคาต่อหน่วย เฉพาะสินค้าประเภท Seafood
 --แบบ Product

SELECT 
    ProductID,
    ProductName,
    UnitPrice
FROM
    Products, Categories
WHERE
    Products.CategoryID = Categories.CategoryID
    AND Categories.CategoryName = 'Seafood';
 
--แบบ Join

SELECT 
    P.ProductID,
    P.ProductName,
    P.UnitPrice
FROM
    Products P
    JOIN Categories C ON P.CategoryID = C.CategoryID
WHERE
    C.CategoryName = 'Seafood';

---------------------------------------------------------------------
--2.จงแสดงชื่อบริษัทลูกค้า ประเทศที่ลูกค้าอยู่ และจำนวนใบสั่งซื้อที่ลูกค้านั้น ๆ ที่รายการสั่งซื้อในปี 1997
--แบบ Product
SELECT 
    c.CompanyName,
    c.Country,
    COUNT(o.OrderID) AS OrderCount
FROM
    Customers c, Orders o
WHERE
    c.CustomerID = o.CustomerID
    AND YEAR(o.OrderDate) = 1997
GROUP BY
    c.CompanyName,
    c.Country;

--แบบ Join

SELECT 
    C.CompanyName,
    C.Country,
    COUNT(O.OrderID) AS OrderCount
FROM
    Customers C
    JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE
    YEAR(O.OrderDate) = 1997
GROUP BY
    C.CompanyName,
    C.Country;

---------------------------------------------------------------------
--3. จงแสดงรหัสสินค้า ชื่อสินค้า ราคาต่อหน่วย ชื่อบริษัทและประเทศที่จัดจำหน่ายสินค้านั้น ๆ
--แบบ Product

SELECT 
    p.ProductID,
    p.ProductName,
    p.UnitPrice,
    s.CompanyName,
    s.Country
FROM
    Products p, Suppliers s
WHERE
    p.SupplierID = s.SupplierID;

--แบบ Join

SELECT 
    P.ProductID,
    P.ProductName,
    P.UnitPrice,
    S.CompanyName,
    S.Country
FROM
    Products P
    JOIN Suppliers S ON P.SupplierID = S.SupplierID;

---------------------------------------------------------------------
--4. ชื่อ-นามสกุลของพนักงานขาย ตำแหน่งงาน และจำนวนใบสั่งซื้อที่แต่ละคนเป็นผู้ทำรายการขาย 
--เฉพาะที่ทำรายการขายช่วงเดือนมกราคม-เมษายน ปี 1997 และแสดงเฉพาะพนักงานที่ทำรายการขายมากกว่า 10 ใบสั่งซื้อ 
--แบบ Product

SELECT 
    e.FirstName + ' ' + e.LastName AS FullName,
    e.Title AS Position,
    COUNT(o.OrderID) AS OrderCount
FROM
    Employees e, Orders o
WHERE
    e.EmployeeID = o.EmployeeID
    AND o.OrderDate >= '1997-01-01'
    AND o.OrderDate < '1997-05-01'
GROUP BY
    e.FirstName,
    e.LastName,
    e.Title
HAVING
    COUNT(o.OrderID) > 10;

--แบบ Join

SELECT 
    E.FirstName + ' ' + E.LastName AS FullName,
    E.Title AS Position,
    COUNT(O.OrderID) AS OrderCount
FROM
    Employees E
    JOIN Orders O ON E.EmployeeID = O.EmployeeID
WHERE
    O.OrderDate >= '1997-01-01'
    AND O.OrderDate < '1997-05-01'
GROUP BY
    E.FirstName,
    E.LastName,
    E.Title
HAVING
    COUNT(O.OrderID) > 10;

---------------------------------------------------------------------
--5.จงแสดงรหัสสินค้า ชื่อสินค้า ยอดขายรวม(ไม่คิดส่วนลด) ของสินค้าแต่ละชนิด
--แบบ Product

SELECT 
    p.ProductID,
    p.ProductName,
    SUM(od.UnitPrice * od.Quantity) AS TotalSales
FROM
    Products p, [Order Details] od
WHERE
    p.ProductID = od.ProductID
GROUP BY
    p.ProductID,
    p.ProductName;

--แบบ Join

SELECT 
    P.ProductID,
    P.ProductName,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalSales
FROM
    Products P
    JOIN [Order Details] OD ON P.ProductID = OD.ProductID
GROUP BY
    P.ProductID,
    P.ProductName;

---------------------------------------------------------------------
/*6.จงแสดงรหัสบริษัทจัดส่ง ชื่อบริษัทจัดส่ง จำนวนใบสั่งซื้อที่จัดส่งไปยังประเทศสหรัฐอเมริกา, 
อิตาลี, สหราชอาณาจักร, แคนาดา ในเดือนมกราคม-สิงหาคม ปี 1997 */
--แบบ Product
SELECT 
    s.ShipperID,
    s.CompanyName,
    COUNT(o.OrderID) AS OrderCount
FROM
    Shippers s, Orders o
WHERE
    s.ShipperID = o.ShipVia
    AND o.ShipCountry IN ('USA', 'Italy', 'UK', 'Canada')
    AND o.OrderDate >= '1997-01-01'
    AND o.OrderDate < '1997-09-01'
GROUP BY
    s.ShipperID,
    s.CompanyName;

--แบบ Join

SELECT 
    S.ShipperID,
    S.CompanyName,
    COUNT(O.OrderID) AS OrderCount
FROM
    Shippers S
    JOIN Orders O ON S.ShipperID = O.ShipVia
WHERE
    O.ShipCountry IN ('USA', 'Italy', 'UK', 'Canada')
    AND O.OrderDate >= '1997-01-01'
    AND O.OrderDate < '1997-09-01'
GROUP BY
    S.ShipperID,
    S.CompanyName;

---------------------------------------------------------------------
-- *** 3 ตาราง ****
/*7 : จงแสดงเลขเดือน ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) เฉพาะรายการสั่งซื้อที่ทำรายการขายในปี 1996 
และจัดส่งไปยังประเทศสหราชอาณาจักร,เบลเยี่ยม, โปรตุเกส */
--แบบ Product

SELECT 
    MONTH(o.OrderDate) AS OrderMonth,
    SUM(od.UnitPrice * od.Quantity) AS TotalOrderAmount
FROM
    Orders o, [Order Details] od
WHERE
    o.OrderID = od.OrderID
    AND o.ShipCountry IN ('UK', 'Belgium', 'Portugal')
    AND YEAR(o.OrderDate) = 1996
GROUP BY
    MONTH(o.OrderDate);

--แบบ Join

SELECT 
    MONTH(O.OrderDate) AS OrderMonth,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalOrderAmount
FROM
    Orders O
    JOIN [Order Details] OD ON O.OrderID = OD.OrderID
WHERE
    O.ShipCountry IN ('UK', 'Belgium', 'Portugal')
    AND YEAR(O.OrderDate) = 1996
GROUP BY
    MONTH(O.OrderDate);

--------------------------------------------------------------------------------

/*8 : จงแสดงข้อมูลรหัสลูกค้า ชื่อบริษัทลูกค้า และยอดรวม(ไม่คิดส่วนลด) เฉพาะใบสั่งซื้อที่ทำรายการสั่งซื้อในเดือน มค. ปี 1997 
จัดเรียงข้อมูลตามยอดสั่งซื้อมากไปหาน้อย*/
--แบบ Product

SELECT 
    c.CustomerID,
    c.CompanyName,
    SUM(od.UnitPrice * od.Quantity) AS TotalOrderAmount
FROM
    Customers c, Orders o, [Order Details] od
WHERE
    c.CustomerID = o.CustomerID
    AND o.OrderID = od.OrderID
    AND o.OrderDate >= '1997-01-01'
    AND o.OrderDate < '1997-02-01'
GROUP BY
    c.CustomerID,
    c.CompanyName
ORDER BY
    TotalOrderAmount DESC;

--แบบ Join

SELECT 
    C.CustomerID,
    C.CompanyName,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalOrderAmount
FROM
    Customers C
    JOIN Orders O ON C.CustomerID = O.CustomerID
    JOIN [Order Details] OD ON O.OrderID = OD.OrderID
WHERE
    O.OrderDate >= '1997-01-01'
    AND O.OrderDate < '1997-02-01'
GROUP BY
    C.CustomerID,
    C.CompanyName
ORDER BY
    TotalOrderAmount DESC;

---------------------------------------------------------------------------------

/*9 : จงแสดงรหัสผู้จัดส่ง ชื่อบริษัทผู้จัดส่ง ยอดรวมค่าจัดส่ง เฉพาะรายการสั่งซื้อที่ Nancy Davolio เป็นผู้ทำรายการขาย*/
--แบบ Product

SELECT 
    s.ShipperID,
    s.CompanyName,
    SUM(o.Freight) AS TotalFreight
FROM
    Shippers s, Orders o, Employees e
WHERE
    s.ShipperID = o.ShipVia
    AND o.EmployeeID = e.EmployeeID
    AND e.FirstName = 'Nancy'
    AND e.LastName = 'Davolio'
GROUP BY
    s.ShipperID,
    s.CompanyName;

--แบบ Join

SELECT 
    S.ShipperID,
    S.CompanyName,
    SUM(O.Freight) AS TotalFreight
FROM
    Shippers S
    JOIN Orders O ON S.ShipperID = O.ShipVia
    JOIN Employees E ON O.EmployeeID = E.EmployeeID
WHERE
    E.FirstName = 'Nancy'
    AND E.LastName = 'Davolio'
GROUP BY
    S.ShipperID,
    S.CompanyName;

---------------------------------------------------------------------------------
/*10 : จงแสดงข้อมูลรหัสใบสั่งซื้อ วันที่สั่งซื้อ รหัสลูกค้าที่สั่งซื้อ ประเทศที่จัดส่ง จำนวนที่สั่งซื้อทั้งหมด ของสินค้าชื่อ Tofu ในช่วงปี 1997*/
--แบบ Product

SELECT 
    o.OrderID,
    o.OrderDate,
    c.CustomerID,
    o.ShipCountry,
    SUM(od.Quantity) AS TotalQuantity
FROM
    Orders o, Customers c, [Order Details] od, Products p
WHERE
    o.CustomerID = c.CustomerID
    AND o.OrderID = od.OrderID
    AND od.ProductID = p.ProductID
    AND p.ProductName = 'Tofu'
    AND YEAR(o.OrderDate) = 1997
GROUP BY
    o.OrderID,
    o.OrderDate,
    c.CustomerID,
    o.ShipCountry;

--แบบ Join
SELECT 
    O.OrderID,
    O.OrderDate,
    C.CustomerID,
    O.ShipCountry,
    SUM(OD.Quantity) AS TotalQuantity
FROM
    Orders O
    JOIN Customers C ON O.CustomerID = C.CustomerID
    JOIN [Order Details] OD ON O.OrderID = OD.OrderID
    JOIN Products P ON OD.ProductID = P.ProductID
WHERE
    P.ProductName = 'Tofu'
    AND YEAR(O.OrderDate) = 1997
GROUP BY
    O.OrderID,
    O.OrderDate,
    C.CustomerID,
    O.ShipCountry;

-----------------------------------------------------------------------------
/*11 : จงแสดงข้อมูลรหัสสินค้า ชื่อสินค้า ยอดขายรวม(ไม่คิดส่วนลด) ของสินค้าแต่ละรายการเฉพาะที่มีการสั่งซื้อในเดือน มค.-สค. ปี 1997*/
--แบบ Product

SELECT 
    p.ProductID,
    p.ProductName,
    SUM(od.UnitPrice * od.Quantity) AS TotalSales
FROM
    Products p, [Order Details] od, Orders o
WHERE
    p.ProductID = od.ProductID
    AND od.OrderID = o.OrderID
    AND o.OrderDate >= '1997-01-01'
    AND o.OrderDate < '1997-09-01'
GROUP BY
    p.ProductID,
    p.ProductName;

--แบบ Join

SELECT 
    P.ProductID,
    P.ProductName,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalSales
FROM
    Products P
    JOIN [Order Details] OD ON P.ProductID = OD.ProductID
    JOIN Orders O ON OD.OrderID = O.OrderID
WHERE
    O.OrderDate >= '1997-01-01'
    AND O.OrderDate < '1997-09-01'
GROUP BY
    P.ProductID,
    P.ProductName;

-----------------------------------------------------------------------------
-- *** 4 ตาราง ****
/*12 : จงแสดงข้อมูลรหัสประเภทสินค้า ชื่อประเภทสินค้า ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) เฉพาะที่มีการจัดส่งไปประเทศสหรัฐอเมริกา ในปี 1997*/
--แบบ Product

SELECT 
    c.CategoryID,
    c.CategoryName,
    SUM(od.UnitPrice * od.Quantity) AS TotalOrderAmount
FROM
    Categories c, Products p, [Order Details] od, Orders o
WHERE
    c.CategoryID = p.CategoryID
    AND p.ProductID = od.ProductID
    AND od.OrderID = o.OrderID
    AND o.ShipCountry = 'USA'
    AND YEAR(o.OrderDate) = 1997
GROUP BY
    c.CategoryID,
    c.CategoryName;

--แบบ Join

SELECT 
    C.CategoryID,
    C.CategoryName,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalOrderAmount
FROM
    Categories C
    JOIN Products P ON C.CategoryID = P.CategoryID
    JOIN [Order Details] OD ON P.ProductID = OD.ProductID
    JOIN Orders O ON OD.OrderID = O.OrderID
WHERE
    O.ShipCountry = 'USA'
    AND YEAR(O.OrderDate) = 1997    
GROUP BY
    C.CategoryID,
    C.CategoryName;

----------------------------------------------------------------------------
/*13 : จงแสดงรหัสพนักงาน ชื่อและนามสกุล(แสดงในคอลัมน์เดียวกัน) ยอดขายรวมของพนักงานแต่ละคน เฉพาะรายการขายที่จัดส่งโดยบริษัท Speedy Express 
ไปยังประเทศสหรัฐอเมริกา และทำการสั่งซื้อในปี 1997 */
--แบบ Product

SELECT 
    e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS FullName,
    SUM(od.UnitPrice * od.Quantity) AS TotalSales
FROM
    Employees e, Orders o, [Order Details] od, Shippers s
WHERE
    e.EmployeeID = o.EmployeeID
    AND o.OrderID = od.OrderID
    AND o.ShipVia = s.ShipperID
    AND s.CompanyName = 'Speedy Express'
    AND o.ShipCountry = 'USA'
    AND YEAR(o.OrderDate) = 1997
GROUP BY
    e.EmployeeID,
    e.FirstName,
    e.LastName;

--แบบ Join

SELECT 
    E.EmployeeID,
    E.FirstName + ' ' + E.LastName AS FullName,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalSales
FROM
    Employees E
    JOIN Orders O ON E.EmployeeID = O.EmployeeID
    JOIN [Order Details] OD ON O.OrderID = OD.OrderID
    JOIN Shippers S ON O.ShipVia = S.ShipperID
WHERE
    S.CompanyName = 'Speedy Express'
    AND O.ShipCountry = 'USA'
    AND YEAR(O.OrderDate) = 1997
GROUP BY
    E.EmployeeID,
    E.FirstName,
    E.LastName;

--------------------------------------------------------------------------
/*14 : จงแสดงรหัสสินค้า ชื่อสินค้า ยอดขายรวม เฉพาะสินค้าที่นำมาจัดจำหน่ายจากประเทศญี่ปุ่น และมีการสั่งซื้อในปี 1997 และจัดส่งไปยังประเทศสหรัฐอเมริกา */
--แบบ Product

SELECT 
    p.ProductID,
    p.ProductName,
    SUM(od.UnitPrice * od.Quantity) AS TotalSales
FROM
    Products p, Suppliers s, [Order Details] od, Orders o
WHERE
    p.SupplierID = s.SupplierID
    AND p.ProductID = od.ProductID
    AND od.OrderID = o.OrderID
    AND s.Country = 'Japan'
    AND YEAR(o.OrderDate) = 1997
    AND o.ShipCountry = 'USA'
GROUP BY
    p.ProductID,
    p.ProductName; 

--แบบ Join

SELECT 
    P.ProductID,
    P.ProductName,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalSales
FROM
    Products P
    JOIN Suppliers S ON P.SupplierID = S.SupplierID
    JOIN [Order Details] OD ON P.ProductID = OD.ProductID
    JOIN Orders O ON OD.OrderID = O.OrderID
WHERE
    S.Country = 'Japan'
    AND YEAR(O.OrderDate) = 1997
    AND O.ShipCountry = 'USA'
GROUP BY
    P.ProductID,
    P.ProductName;

----------------------------------------------------------------------------
-- *** 5 ตาราง ***
/*15 : จงแสดงรหัสลูกค้า ชื่อบริษัทลูกค้า ยอดสั่งซื้อรวมของการสั่งซื้อสินค้าประเภท Beverages ของลูกค้าแต่ละบริษัท  และสั่งซื้อในปี 1997 จัดเรียงตามยอดสั่งซื้อจากมากไปหาน้อย*/
--แบบ Product

SELECT 
    c.CustomerID,
    c.CompanyName,
    SUM(od.UnitPrice * od.Quantity) AS TotalOrderAmount
FROM
    Customers c, Orders o, [Order Details] od, Products p, Categories cat
WHERE
    c.CustomerID = o.CustomerID
    AND o.OrderID = od.OrderID
    AND od.ProductID = p.ProductID
    AND p.CategoryID = cat.CategoryID
    AND cat.CategoryName = 'Beverages'
    AND YEAR(o.OrderDate) = 1997
GROUP BY
    c.CustomerID,
    c.CompanyName
ORDER BY
    TotalOrderAmount DESC;

--แบบ Join

SELECT 
    C.CustomerID,
    C.CompanyName,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalOrderAmount
FROM
    Customers C
    JOIN Orders O ON C.CustomerID = O.CustomerID
    JOIN [Order Details] OD ON O.OrderID = OD.OrderID
    JOIN Products P ON OD.ProductID = P.ProductID
    JOIN Categories CAT ON P.CategoryID = CAT.CategoryID
WHERE
    CAT.CategoryName = 'Beverages'
    AND YEAR(O.OrderDate) = 1997
GROUP BY
    C.CustomerID,
    C.CompanyName
ORDER BY
    TotalOrderAmount DESC;

---------------------------------------------------------------------------
/*16 : จงแสดงรหัสผู้จัดส่ง ชื่อบริษัทที่จัดส่ง จำนวนใบสั่งซื้อที่จัดส่งสินค้าประเภท Seafood ไปยังประเทศสหรัฐอเมริกา ในปี 1997 */
--แบบ Product

SELECT 
    s.ShipperID,
    s.CompanyName,
    COUNT(o.OrderID) AS OrderCount
FROM
    Shippers s, Orders o, [Order Details] od, Products p, Categories cat
WHERE
    s.ShipperID = o.ShipVia
    AND o.OrderID = od.OrderID
    AND od.ProductID = p.ProductID
    AND p.CategoryID = cat.CategoryID
    AND cat.CategoryName = 'Seafood'
    AND o.ShipCountry = 'USA'
    AND YEAR(o.OrderDate) = 1997
GROUP BY
    s.ShipperID,
    s.CompanyName;

--แบบ Join

SELECT 
    S.ShipperID,
    S.CompanyName,
    COUNT(O.OrderID) AS OrderCount
FROM
    Shippers S
    JOIN Orders O ON S.ShipperID = O.ShipVia
    JOIN [Order Details] OD ON O.OrderID = OD.OrderID
    JOIN Products P ON OD.ProductID = P.ProductID
    JOIN Categories CAT ON P.CategoryID = CAT.CategoryID    
WHERE
    CAT.CategoryName = 'Seafood'
    AND O.ShipCountry = 'USA'
    AND YEAR(O.OrderDate) = 1997
GROUP BY
    S.ShipperID,
    S.CompanyName;

---------------------------------------------------------------------------
-- *** 6 ตาราง ***
/*17 : จงแสดงรหัสประเภทสินค้า ชื่อประเภท ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) ที่ทำรายการขายโดย Margaret Peacock ในปี 1997 
และสั่งซื้อโดยลูกค้าที่อาศัยอยู่ในประเทศสหรัฐอเมริกา สหราชอาณาจักร แคนาดา */

--แบบ Product

SELECT 
    cat.CategoryID,
    cat.CategoryName,
    SUM(od.UnitPrice * od.Quantity) AS TotalOrderAmount
FROM
    Categories cat, Products p, [Order Details] od, Orders o, Customers c,
    Employees e
WHERE
    cat.CategoryID = p.CategoryID
    AND p.ProductID = od.ProductID
    AND od.OrderID = o.OrderID
    AND o.CustomerID = c.CustomerID
    AND o.EmployeeID = e.EmployeeID
    AND e.FirstName = 'Margaret'
    AND e.LastName = 'Peacock'
    AND c.Country IN ('USA', 'UK', 'Canada')
    AND YEAR(o.OrderDate) = 1997
GROUP BY
    cat.CategoryID,
    cat.CategoryName;
    
--แบบ Join

SELECT 
    CAT.CategoryID,
    CAT.CategoryName,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalOrderAmount
FROM
    Categories CAT
    JOIN Products P ON CAT.CategoryID = P.CategoryID
    JOIN [Order Details] OD ON P.ProductID = OD.ProductID
    JOIN Orders O ON OD.OrderID = O.OrderID
    JOIN Customers C ON O.CustomerID = C.CustomerID
    JOIN Employees E ON O.EmployeeID = E.EmployeeID
WHERE
    E.FirstName = 'Margaret'
    AND E.LastName = 'Peacock'
    AND C.Country IN ('USA', 'UK', 'Canada')
    AND YEAR(O.OrderDate) = 1997    
GROUP BY
    CAT.CategoryID,
    CAT.CategoryName;

---------------------------------------------------------------------------
/*18 : จงแสดงรหัสสินค้า ชื่อสินค้า ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) ของสินค้าที่จัดจำหน่ายโดยบริษัทที่อยู่ประเทศสหรัฐอเมริกา ที่มีการสั่งซื้อในปี 1997 
จากลูกค้าที่อาศัยอยู่ในประเทศสหรัฐอเมริกา และทำการขายโดยพนักงานที่อาศัยอยู่ในประเทศสหรัฐอเมริกา */

--แบบ Product

SELECT 
    p.ProductID,
    p.ProductName,
    SUM(od.UnitPrice * od.Quantity) AS TotalOrderAmount
FROM
    Products p, Suppliers s, [Order Details] od, Orders o, Customers c,
    Employees e
WHERE
    p.SupplierID = s.SupplierID
    AND p.ProductID = od.ProductID
    AND od.OrderID = o.OrderID
    AND o.CustomerID = c.CustomerID
    AND o.EmployeeID = e.EmployeeID
    AND s.Country = 'USA'
    AND c.Country = 'USA'
    AND e.Country = 'USA'
    AND YEAR(o.OrderDate) = 1997
GROUP BY
    p.ProductID,
    p.ProductName;

--แบบ Join

SELECT 
    P.ProductID,
    P.ProductName,
    SUM(OD.UnitPrice * OD.Quantity) AS TotalOrderAmount
FROM
    Products P
    JOIN Suppliers S ON P.SupplierID = S.SupplierID
    JOIN [Order Details] OD ON P.ProductID = OD.ProductID
    JOIN Orders O ON OD.OrderID = O.OrderID
    JOIN Customers C ON O.CustomerID = C.CustomerID
    JOIN Employees E ON O.EmployeeID = E.EmployeeID
WHERE
    S.Country = 'USA'
    AND C.Country = 'USA'
    AND E.Country = 'USA'
    AND YEAR(O.OrderDate) = 1997
GROUP BY
    P.ProductID,
    P.ProductName;


---------------------------------------------------------------------------
