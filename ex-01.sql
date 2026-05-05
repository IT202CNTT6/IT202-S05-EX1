CREATE DATABASE ex_01;
USE ex_01;

SELECT restaurant_name, address, rating
FROM Restaurants
WHERE district = 'Quận 1' OR district = 'Quận 3' AND rating > 4.0;

-- Do thứ tự ưu tiên toán tử trong SQL AND được ưu tiên hơn OR 
-- Nên tất cả cửa hàng ở quận 1 được lấy bất kể cả rating 2.0-3.0

-- Sửa thành 
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0;