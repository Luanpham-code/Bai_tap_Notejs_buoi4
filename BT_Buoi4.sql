--Tạo bảng Users
CREATE TABLE
	IF NOT EXISTS `User` (
		`user_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		-- 
		`fullName` VARCHAR(255),
		`password`  VARCHAR(255),
		`email` VARCHAR(255) NOT NULL UNIQUE,
		-- 
		
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);
	
--Tạo bảng Food
CREATE TABLE
	IF NOT EXISTS `Food` (
		`food_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		-- 
		`food_name` VARCHAR(255),
		`image`  VARCHAR(255),
		`price` float,
		`desc`  VARCHAR(255),
		`type_id` INT,
		
		-- 
		
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);
	
--Tạo bảng Food_type
CREATE TABLE
	IF NOT EXISTS `Food_type` (
		`food_type` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		`type_name` VARCHAR(255),

		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);
	
	
--Tạo bảng sub_Food
CREATE TABLE
	IF NOT EXISTS `Sub_food` (
		`sub_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		-- 
		`sub_name` VARCHAR(255),
		`sub_price` float,
		`food_id` INT,
		
		-- 
		
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);

--Tạo bảng order
CREATE TABLE
	IF NOT EXISTS `order` (
		`user_id` INT,
		`food_id` INT,
		`amount` INT,
		`code` VARCHAR(255),
		`arr_sub_id` VARCHAR(255),
		
		
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);
	
--Tạo bảng restaurant
CREATE TABLE
	IF NOT EXISTS `Restaurant` (
		`res_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		-- 
		`res_name` VARCHAR(255),
		`image` VARCHAR(255),
		`desc` VARCHAR(255),
		
		-- 
		
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);
	
--Tạo bảng rate_res
CREATE TABLE
	IF NOT EXISTS `Rate_res` (
	    `user_id`INT,
		`res_id` INT, 
		`amount` INT,
		`date_rate` datetime,
		
		-- 
		
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);
	
--Tạo bảng Like_res
CREATE TABLE
	IF NOT EXISTS `Like_res` (
	    `user_id`INT,
		`res_id` INT, 
		`date_like` datetime,
		
		-- 
		
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);
	
	
-- Nhập theo dữ liệu bản User	
INSERT INTO `User` (`fullName`, `password`, `email`) VALUES
					('Tính', '123456', 'Tinh@gmail.com'),
					('Tú', '123456', 'Tu@gmail.com'),
					('Tài', '123456', 'Tai@gmail.com'),
					('Hữu', '123456', 'Huu@gmail.com'),
					('Cao', '123456', 'Cao@gmail.com'),
					('Vân', '123456', 'Van@gmail.com')


--Tìm 5 người đã like nhà hàng nhiều nhất
SELECT 
    `User`.user_id,
    `User`.fullName,
    `User`.email,
    COUNT(`Like_res`.user_id) AS total_likes
FROM `User`
INNER JOIN `Like_res` ON `User`.user_id = `Like_res`.user_id
GROUP BY `User`.user_id, `User`.fullName, `User`.email
ORDER BY total_likes DESC
LIMIT 5;


--Tìm 2 nhà hàng có lượt like nhiều nhất.
SELECT 
   `Restaurant`.res_id,
   `Restaurant`.res_name,
   COUNT(`Like_res`.res_id) AS total_likes
fROM `Restaurant`
INNER JOIN `Like_res` ON  `Restaurant`.res_id = `Like_res`.res_id
GROUP BY `Restaurant`.res_id, `Restaurant`.res_name
ORDER BY total_likes DESC
LIMIT 2;

--Tìm người đã đặt hàng nhiều nhất.
SELECT 
    `User`.user_id,
    `User`.fullName,
    `User`.email,
    COUNT(`order`.user_id) AS total_orders
FROM `User`
INNER JOIN `order` ON `User`.user_id = `order`.user_id
GROUP BY `User`.user_id, `User`.fullName, `User`.email
ORDER BY total_orders DESC
LIMIT 1;

--Tìm người dùng không hoạt động trong hệ thống (không đặt hàng, không like, không đánh giá nhà hàng)

SELECT * 
FROM `User`
LEFT JOIN `order` ON `User`.user_id = `order`.user_id
LEFT JOIN `Like_res` ON  `User`.user_id = `Like_res`.res_id
LEFT JOIN `Rate_res` ON `User`.user_id = `Rate_res`.user_id
WHERE `order`.user_id IS NULL AND`Like_res`.res_id IS NULL AND `Rate_res`.user_id IS NULL