/*
SQLyog Ultimate v12.08 (64 bit)
MySQL - 8.0.28 : Database - restaurant
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`restaurant` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `restaurant`;

/*Table structure for table `meal` */

DROP TABLE IF EXISTS `meal`;

CREATE TABLE `meal` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `meal_name` varchar(20) NOT NULL,
  `money` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`meal_name`),
  UNIQUE KEY `Id` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `meal` */

insert  into `meal`(`Id`,`meal_name`,`money`) values (1,'水果拼盘',6),(2,'水煮肉片',20),(5,'水煮豆腐',6.6),(3,'番茄炒蛋',10),(6,'肉片连汤',9.9),(4,'花生牛奶',4),(8,'阿斯蒂芬',23),(7,'黄焖豆腐',8.8);

/*Table structure for table `order` */

DROP TABLE IF EXISTS `order`;

CREATE TABLE `order` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `userId` varchar(10) NOT NULL,
  `meal_name` varchar(20) NOT NULL,
  `count` int NOT NULL DEFAULT '1',
  `o_meal_money` double DEFAULT '0',
  PRIMARY KEY (`Id`),
  KEY `meal_name` (`meal_name`),
  KEY `userId` (`userId`),
  CONSTRAINT `order_ibfk_1` FOREIGN KEY (`meal_name`) REFERENCES `meal` (`meal_name`),
  CONSTRAINT `order_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `order` */

insert  into `order`(`Id`,`userId`,`meal_name`,`count`,`o_meal_money`) values (11,'0947719479','水煮肉片',2,40),(15,'3724069408','水煮肉片',1,20),(16,'0165956741','水煮肉片',5,100),(17,'0165956741','水果拼盘',1,6),(18,'0165956741','花生牛奶',3,12),(19,'4654700562','花生牛奶',1,4),(20,'4654700562','花生牛奶',1,4),(21,'4654700562','花生牛奶',1,4),(31,'0507683164','水果拼盘',16,96);

/*Table structure for table `user` */

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `userId` varchar(10) NOT NULL,
  PRIMARY KEY (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `user` */

insert  into `user`(`userId`) values ('0165956741'),('0507683164'),('0947719479'),('2311583488'),('3724069408'),('4654700562');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
