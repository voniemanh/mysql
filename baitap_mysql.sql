-- Tạo database
DROP DATABASE IF EXISTS `mysql_baitap1`;
CREATE DATABASE `mysql_baitap1`;
USE `mysql_baitap1`;

-- Tạo bảng users
CREATE TABLE IF NOT EXISTS `users` (
  `user_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `fullName` VARCHAR(255),
  `email` VARCHAR(255) NOT NULL UNIQUE,
  `password` VARCHAR(255),
  `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
  `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tạo bảng food_types
CREATE TABLE `food_types` (
  `type_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `type_name` VARCHAR(255) NOT NULL,
  `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
  `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tạo bảng foods
CREATE TABLE `foods` (
  `food_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `food_name` VARCHAR(255) NOT NULL,
  `image` VARCHAR(255),
  `price` FLOAT NOT NULL,
  `desc` VARCHAR(255) NOT NULL,
  `type_id` INT,
  FOREIGN KEY (`type_id`) REFERENCES `food_types`(`type_id`),
  `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
  `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tạo bảng sub_foods
CREATE TABLE `sub_foods` (
  `sub_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `sub_name` VARCHAR(255) NOT NULL,
  `sub_price` FLOAT NOT NULL,
  `food_id` INT,
  FOREIGN KEY (`food_id`) REFERENCES `foods`(`food_id`),
  `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
  `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tạo bảng restaurants
CREATE TABLE `restaurants` (
  `res_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `res_name` VARCHAR(255) NOT NULL,
  `image` VARCHAR(255),
  `desc` VARCHAR(255) NOT NULL,
  `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
  `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tạo bảng orders
CREATE TABLE `orders` (
  `order_id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `food_id` INT NOT NULL,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`),
  FOREIGN KEY (`food_id`) REFERENCES `foods`(`food_id`),
  `amount` DOUBLE NOT NULL,
  `code` VARCHAR(255) NOT NULL,
  `arr_sub_id` VARCHAR(150) NOT NULL,
  `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
  `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tạo bảng rate_res
CREATE TABLE `rate_res` (
  `user_id` INT NOT NULL,
  `res_id` INT NOT NULL,
  `amount` INT NOT NULL,
  `date_rate` DATETIME,
  PRIMARY KEY (`user_id`, `res_id`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`),
  FOREIGN KEY (`res_id`) REFERENCES `restaurants`(`res_id`),
  `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
  `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tạo bảng like_res
CREATE TABLE `like_res` (
  `user_id` INT NOT NULL,
  `res_id` INT NOT NULL,
  `date_like` DATETIME,
  `type_name` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`user_id`, `res_id`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`),
  FOREIGN KEY (`res_id`) REFERENCES `restaurants`(`res_id`),
  `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
  `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Chèn dữ liệu mẫu
-- users
INSERT INTO `users` (`fullName`, `email`, `password`) VALUES
('Nguyen Van A', 'a@example.com', '123456'),
('Tran Thi B', 'b@example.com', 'abcdef'),
('Le Van C', 'c@example.com', 'password'),
('Nguyen Van K', 'k@example.com', '333333'),
('Tran Thi L', 'l@example.com', '444444'),
('Le Van M', 'm@example.com', '555555'),
('Pham Van N', 'n@example.com', '666666'),
('Hoang Thi O', 'o@example.com', '777777'),
('Nguyen Van P', 'p@example.com', '888888'),
('Tran Thi Q', 'q@example.com', '999999');

-- food_types
INSERT INTO `food_types` (`type_name`) VALUES
('Pizza'),('Burger'),('Drink'),('Sushi'),('BBQ'),('Ice Cream'),('Wraps'),('Fries'),('Noodles'),('Coffee');

-- foods
INSERT INTO `foods` (`food_name`, `image`, `price`, `desc`, `type_id`) VALUES
('Pepperoni Pizza','pepperoni.jpg',12.5,'Spicy pizza',1),
('Cheese Burger','cheeseburger.jpg',8.0,'Juicy burger',2),
('Coke','coke.jpg',2.0,'Refreshing drink',3),
('Salmon Sushi','sushi.jpg',13.5,'Fresh salmon',4),
('BBQ Ribs','bbq.jpg',18.0,'Smoky ribs',5),
('Vanilla Ice Cream','icecream.jpg',3.0,'Sweet dessert',6),
('Chicken Wrap','wrap.jpg',7.5,'Grilled wrap',7),
('French Fries','fries.jpg',2.5,'Crispy fries',8),
('Beef Noodles','noodles.jpg',9.0,'Delicious noodles',9),
('Cappuccino','coffee.jpg',4.0,'Hot coffee',10);

-- sub_foods
INSERT INTO `sub_foods` (`sub_name`, `sub_price`, `food_id`) VALUES
('Extra Cheese',1.5,1),
('Bacon',2.0,2),
('Ice Cubes',0.5,3),
('Wasabi',0.5,4),
('BBQ Sauce',1.0,5),
('Chocolate Syrup',0.8,6),
('Extra Chicken',1.5,7),
('Ketchup',0.3,8),
('Extra Beef',2.0,9),
('Cinnamon',0.5,10);

-- restaurants
INSERT INTO `restaurants` (`res_name`, `image`, `desc`) VALUES
('Pizza House','pizza_house.jpg','Best pizza'),
('Burger King','burger_king.jpg','Tasty burgers'),
('Drink Station','drink_station.jpg','Cold drinks'),
('Sushi World','sushi_world.jpg','Fresh sushi'),
('BBQ Heaven','bbq_heaven.jpg','Best BBQ'),
('Ice Cream Corner','icecream_corner.jpg','Sweet treats'),
('Wrap Station','wrap_station.jpg','Wraps to go'),
('Fry House','fry_house.jpg','Fries & sides'),
('Noodle Shop','noodle_shop.jpg','Noodles around the world'),
('Coffee House','coffee_house.jpg','Specialty coffee');

-- orders
INSERT INTO `orders` (`user_id`,`food_id`,`amount`,`code`,`arr_sub_id`) VALUES
(1,1,12.5,'ORD001','1'),
(2,2,8.0,'ORD002','2'),
(3,3,2.0,'ORD003','3'),
(4,4,13.5,'ORD004','4'),
(5,5,18.0,'ORD005','5'),
(6,6,3.0,'ORD006','6'),
(7,7,7.5,'ORD007','7'),
(8,8,2.5,'ORD008','8'),
(9,9,9.0,'ORD009','9'),
(10,10,4.0,'ORD010','10');

-- rate_res
INSERT INTO `rate_res` (`user_id`,`res_id`,`amount`,`date_rate`) VALUES
(1,1,5,'2025-11-23 10:00:00'),
(2,2,4,'2025-11-23 11:00:00'),
(3,3,5,'2025-11-23 12:00:00'),
(4,4,4,'2025-11-24 10:00:00'),
(5,5,5,'2025-11-24 10:30:00'),
(6,6,4,'2025-11-24 11:00:00'),
(7,7,5,'2025-11-24 11:30:00'),
(8,8,4,'2025-11-24 12:00:00'),
(9,9,5,'2025-11-24 12:30:00'),
(10,10,5,'2025-11-24 13:00:00');

-- like_res
INSERT INTO `like_res` (`user_id`,`res_id`,`date_like`,`type_name`) VALUES
(1,1,'2025-11-23 09:00:00','love'),
(2,2,'2025-11-23 09:30:00','like'),
(3,3,'2025-11-23 10:00:00','favorite'),
(4,4,'2025-11-24 09:00:00','love'),
(5,5,'2025-11-24 09:15:00','like'),
(6,6,'2025-11-24 09:30:00','favorite'),
(7,7,'2025-11-24 09:45:00','love'),
(8,8,'2025-11-24 10:00:00','like'),
(9,9,'2025-11-24 10:15:00','favorite'),
(10,10,'2025-11-24 10:30:00','love');

-- Truy vấn 
-- 5 người like nhiều nhất
SELECT `users`.`user_id`,`fullName`,`email`,COUNT(`like_res`.`user_id`) AS `SoLuong`
FROM `like_res` 
INNER JOIN `users` ON `like_res`.`user_id` = `users`.`user_id`
GROUP BY `users`.`user_id`,`users`.`fullName`,`users`.`email`
ORDER BY SoLuong DESC
LIMIT 5;

-- 2 nhà hàng nhiều lượt like nhất
SELECT `restaurants`.`res_id`,`restaurants`.`res_name`,COUNT(`like_res`.`res_id`) AS `SoLuong`
FROM `like_res`
INNER JOIN `restaurants` ON `like_res`.`res_id` = `restaurants`.`res_id`
GROUP BY `restaurants`.`res_id`,`restaurants`.`res_name`
ORDER BY `SoLuong` DESC
LIMIT 2;

-- Người đặt hàng nhiều nhất
SELECT `users`.`user_id`,`users`.`fullName`,`users`.`email`,COUNT(`orders`.`order_id`) AS `SoLuong`
FROM `orders`
INNER JOIN `users` ON `orders`.`user_id` = `users`.`user_id`
GROUP BY `users`.`user_id`,`users`.`fullName`,`users`.`email`
ORDER BY `SoLuong` DESC
LIMIT 5;

-- Người không hoạt động (không đặt, không like, không rate)
SELECT `users`.`user_id`,`users`.`fullName`,`users`.`email`
FROM `users` 
LEFT JOIN `orders` ON `users`.`user_id`=`orders`.`user_id`
LEFT JOIN `like_res` ON `users`.`user_id`=`like_res`.`user_id`
LEFT JOIN `rate_res` ON `users`.`user_id`=`rate_res`.`user_id`
WHERE `orders`.`order_id` IS NULL AND `like_res`.`user_id` IS NULL AND `rate_res`.`user_id` IS NULL;
