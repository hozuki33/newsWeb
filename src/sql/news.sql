-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: news
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `role` varchar(20) DEFAULT 'admin',
  `status` tinyint DEFAULT '1',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'admin','admin','wwt','admin',1,'2025-12-11 05:27:43');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'今日要闻','2025-12-08 17:38:05','2025-12-08 17:38:05'),(2,'游戏快报','2025-12-08 17:38:05','2025-12-17 16:04:22'),(3,'动画资讯','2025-12-08 17:38:05','2025-12-17 16:04:22'),(4,'通知公告','2025-12-08 17:38:05','2025-12-08 17:38:05');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comment`
--

DROP TABLE IF EXISTS `comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `news_id` int NOT NULL,
  `user_id` int NOT NULL,
  `content` varchar(500) NOT NULL,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_comment_news` (`news_id`),
  KEY `fk_comment_user` (`user_id`),
  CONSTRAINT `fk_comment_news` FOREIGN KEY (`news_id`) REFERENCES `news` (`id`),
  CONSTRAINT `fk_comment_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment`
--

LOCK TABLES `comment` WRITE;
/*!40000 ALTER TABLE `comment` DISABLE KEYS */;
INSERT INTO `comment` VALUES (25,44,3,'12345\n','2026-01-02 16:49:16'),(26,28,3,'11111','2026-01-02 16:59:12');
/*!40000 ALTER TABLE `comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `news` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `category_id` int NOT NULL,
  `cover_url` varchar(500) DEFAULT NULL,
  `author` varchar(50) DEFAULT '管理员',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_news_category` (`category_id`),
  CONSTRAINT `fk_news_category` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (25,'《KERORO 军曹》新作电视动画预定2026 年秋季开播将采用全新配音阵容登场','<p>&nbsp;&nbsp;&nbsp;&nbsp;由吉崎观音所著漫画作品《KERORO 军曹》继先前宣布将推出新作剧场版的消息后，官方于今天进一步公开新作电视动画将于2026 年秋季开播的消息，届时电视动画版将会采用全新的配音阵容。</p><p>&nbsp;</p><ul><li><figcaption><img alt=\"image\" src=\"https://p2.bahamut.com.tw/B/2KU/30/08c13357f612302b8cf62c42dd1wy1m5.JPG?v=1766484266915\"/></figcaption></li></ul><p>&nbsp;</p><p>　　《KERORO 军曹》故事描述，地球的丰富资源引发外星人的侵略，首批先锋部队也各自降落在地球各角落，而这群外星人的长相竟然……酷似「青蛙」！ ？这群在日向家突然降临，来自外星球却酷似青蛙的外星人，不但无法达成任务，还阴错阳差的反而在地球上过着愉快的佣人般的生活……</p><p>&nbsp;</p><p>　　配合这次新作电视动画，官方表示届时开播将会采用全新的配音团队，而同样预定将在2026 年推出的《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E6%96%B0%E5%8A%87%E5%A0%B4%E7%89%88%E2%98%86KERORO+%E8%BB%8D%E6%9B%B9+%E5%BE%A9%E6%B4%BB%E5%BE%8C%E9%9A%A8%E5%8D%B3%E9%9D%A2%E8%87%A8%E5%9C%B0%E7%90%83%E6%BB%85%E4%BA%A1%E5%8D%B1%E6%A9%9F%E6%98%AF%E4%B9%9F%EF%BC%81\" target=\"_blank\">新剧场版☆KERORO 军曹复活后随即面临地球灭亡危机是也！</a>》则是会继续采用原班人马配音，这也意味者动画的粉丝们，明年将可以同时看见原有声优班底以及全新声优班底的《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=KERORO+%E8%BB%8D%E6%9B%B9\" target=\"_blank\">KERORO 军曹</a>》。</p><p>&nbsp;</p><p>　　新作电视动画《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=KERORO+%E8%BB%8D%E6%9B%B9%E2%98%86\" target=\"_blank\">KERORO 军曹☆</a>》目前预定将于2026 年秋季开播，对于本作有兴趣的人，可关注后续相关报导。</p>',3,'http://localhost:8080/upload/1766493510641.png','','2025-12-23 20:38:41','2025-12-30 19:24:13'),(26,'动画《一拳超人第三季》第二季度预计2027 年播出','<p>由ONE 担任原作、村田雄介绘制作品改编，现正于巴哈姆特动画疯播出中的电视动画《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E4%B8%80%E6%8B%B3%E8%B6%85%E4%BA%BA%20%E7%AC%AC%E4%B8%89%E5%AD%A3\" target=\"_blank\">一拳超人第三季</a>》。就在29 日最终话播毕后，官方也立即宣布动画三期的第二季度预计自2027 年播出，并释出前导视觉图与特报影片。<br/><br/></p><p><img src=\"https://p2.bahamut.com.tw/B/2KU/68/6125f7f213d006f4ae33b0e0d91x0p45.JPG\" alt=\"image\"/></p><p><br/>　　由ONE 担任原作、村田雄介负责作画的漫画作品《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E4%B8%80%E6%8B%B3%E8%B6%85%E4%BA%BA\" target=\"_blank\">一拳超人</a>》，描述就职过程中找不到出路的主角「埼玉」，遭遇到要夺走一位少年生命的螃蟹异变人后，回忆起年少年时「想要成为英雄」的想法，于是奋起战斗并救下了少年。重拾对于成为英雄的志向后，埼玉苦练了三年、以掉光所有头发为代价，化身成毫无弱点的超级英雄，只需一拳便能轻松地击败怪兽。之后他与弟子杰诺斯一起加入了英雄协会，开始了与众多英雄对抗各种怪物的生活。</p>',3,'http://localhost:8080/upload/1767085067030.png','','2025-12-30 15:27:05','2026-01-02 15:20:01'),(27,'《辉夜姬想让人告白》宣布新作剧场版「完结篇」制作消息','<p>&nbsp;&nbsp;&nbsp;&nbsp;由赤坂アカ所著、曾多次改编成电视动画的漫画作品《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E8%BC%9D%E5%A4%9C%E5%A7%AC%E6%83%B3%E8%AE%93%E4%BA%BA%E5%91%8A%E7%99%BD%EF%BD%9E%E5%A4%A9%E6%89%8D%E5%80%91%E7%9A%84%E6%88%80%E6%84%9B%E9%A0%AD%E8%85%A6%E6%88%B0%EF%BD%9E\" target=\"_blank\">辉夜姬想让人告白～天才们的恋爱头脑战～</a>》（台湾由东立出版社代理出版）。官方就在31 日这天正式告知完全新作剧场版动画制作确定，作品副标题为《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E8%BC%9D%E5%A4%9C%E5%A7%AC%E6%83%B3%E8%AE%93%E4%BA%BA%E5%91%8A%E7%99%BD%20%E5%AE%8C%E7%B5%90%E7%AF%87\" target=\"_blank\">辉夜姬想让人告白完结篇</a>》。有关剧场版动画的更多消息，如有兴趣的还请持续锁定后续报导。</p><p>&nbsp;&nbsp;&nbsp;&nbsp;家庭背景与人品都很棒，一大群有前途的秀才所聚集的秀知院学园。在那里的学生会相遇的副会长四宫辉夜与会长白银御行原本应该是彼此受到了对方吸引…但想不到都过半年了却仍然什么事情也没发生。最麻烦的是这两个自尊心超强、无法坦率的家伙，居然开始想着要“设法让对方向自己告白”！ ？直到恋情有下落之前会很欢乐的故事，感觉很新鲜的“斗智”爱情喜剧、就此开战。<br/><br/>　　《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E8%BC%9D%E5%A4%9C%E5%A7%AC%E6%83%B3%E8%AE%93%E4%BA%BA%E5%91%8A%E7%99%BD%EF%BD%9E%E5%A4%A9%E6%89%8D%E5%80%91%E7%9A%84%E6%88%80%E6%84%9B%E9%A0%AD%E8%85%A6%E6%88%B0%EF%BD%9E\" target=\"_blank\">辉夜姬想让人告白～天才们的恋爱头脑战～</a>》曾四度改编成电视动画和特别篇动画，分别于2019 年、2020 年、2022 年以及2025 年开播，原作漫画也已于2022 年连载完毕。<br/><br/></p><p>&nbsp;<img src=\"https://p2.bahamut.com.tw/B/2KU/81/61b0c7e3ac384dd25c8a70925f1x1bp5.JPG\" alt=\"image\"/><br/><img src=\"https://p2.bahamut.com.tw/B/2KU/82/164607d0361094cea87a0675431x1bq5.JPG\" alt=\"image\"/>&nbsp;</p><p>&nbsp;</p>',3,'http://localhost:8080/upload/1767337875298.png','','2026-01-02 15:11:28','2026-01-02 15:12:50'),(28,'岩明均《历史之眼》宣布改编电视动画公开前导视觉图与宣传影片','<p>&nbsp;&nbsp;&nbsp;&nbsp;由岩明均所著漫画作品《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E6%AD%B7%E5%8F%B2%E4%B9%8B%E7%9C%BC\" target=\"_blank\">历史之眼</a>》，官方于稍早宣布改编电视动画的消息，并且公开了前导视觉图与宣传影片。</p><p>&nbsp;</p><ul><li><figcaption><img src=\"https://p2.bahamut.com.tw/B/2KU/76/8bc3aab8e08c4c1d25b1399a5c1x1bk5.JPG?v=1767318603846\" alt=\"image\"/></figcaption></li></ul><p>&nbsp;</p><p>　　《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E6%AD%B7%E5%8F%B2%E4%B9%8B%E7%9C%BC\" target=\"_blank\">历史之眼</a>》故事中，尤米尼斯亲身处于留名于历史的战场上。他也参与了多场战争的策划。但是为什么，他的名字没有和国王与其他部将一起被纪录下来？因为他正是「做纪录」的那个人吗？然而在某一天，他不再记录了。这一名纪录者成了「被纪录的人」，踏上历史的舞台。</p><p>&nbsp;</p><p>　　本作是于讲谈社「月刊Afternoon」连载的漫画作品，目前单行本发行至第12 集，台湾则是由东立出版社代理发行。这次改编电视动画，将由LIDENFILMS 负责动画制作，详情尚待官方进一步公开。</p><p>&nbsp;</p><p>　　对于改编动画，原作者岩明均表示：「这部作品是在40 多年前构想、20 多年前在一间小工作室的纸上开始创作。如今，藉由许多人赋予它跃动的生命，我发自内心为作品献上祝福。」</p>',1,'http://localhost:8080/upload/1767337939620.png','','2026-01-02 15:12:20','2026-01-02 15:12:20'),(29,'Acacia 公开《魔法少女的魔女审判》等三款作品2026 年发售消息','<p>&nbsp;&nbsp;&nbsp;&nbsp;游戏团队Acacia 公开旗下三款作品在2026 年的发售计画，将推出《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%AD%94%E6%B3%95%E5%B0%91%E5%A5%B3%E7%9A%84%E9%AD%94%E5%A5%B3%E5%AF%A9%E5%88%A4\" target=\"_blank\">魔法少女的魔女审判</a>》Switch 版，以及《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%AD%94%E6%B3%95%E5%B0%91%E5%A5%B3%E7%9A%84%E5%9B%A0%E7%BF%92%E6%9D%91\" target=\"_blank\">魔法少女的因习村</a>（魔法少女ノ因习村）》和《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E4%B8%BB%E6%92%AD%E5%B0%91%E5%A5%B3%E7%9A%84%E7%A7%98%E5%AF%86%E5%B8%B3%E8%99%9F%E8%BF%B7%E5%AE%AE\" target=\"_blank\">主播少女的秘密帐号迷宫</a>（配信少女ノ里垢迷宫）》Steam 版。</p><p>&nbsp;</p><ul><li><figcaption><img alt=\"image\" src=\"https://p2.bahamut.com.tw/B/2KU/33/cdc66d80b15381d0a93f991d6c1x1fx5.JPG?v=1767329251698\"/></figcaption></li></ul><p>&nbsp;</p><p>　　Acacia 于官方X 表示，感谢玩家在2025 年的支持，他们将在2026 年带来三款「异常」作品，分别为《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%AD%94%E6%B3%95%E5%B0%91%E5%A5%B3%E7%9A%84%E9%AD%94%E5%A5%B3%E5%AF%A9%E5%88%A4\" target=\"_blank\">魔法少女的魔女审判</a>》Switch 版，以及在Steam 平台发售的《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%AD%94%E6%B3%95%E5%B0%91%E5%A5%B3%E7%9A%84%E5%9B%A0%E7%BF%92%E6%9D%91\" target=\"_blank\">魔法少女的因习村</a>》与《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E4%B8%BB%E6%92%AD%E5%B0%91%E5%A5%B3%E7%9A%84%E7%A7%98%E5%AF%86%E5%B8%B3%E8%99%9F%E8%BF%B7%E5%AE%AE\" target=\"_blank\">主播少女的秘密帐号迷宫</a>》。</p><p>&nbsp;&nbsp;&nbsp;&nbsp;《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%AD%94%E6%B3%95%E5%B0%91%E5%A5%B3%E7%9A%84%E5%9B%A0%E7%BF%92%E6%9D%91\" target=\"_blank\">魔法少女的因习村</a>》由制作过《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%AD%94%E6%B3%95%E5%B0%91%E5%A5%B3%E7%9A%84%E9%AD%94%E5%A5%B3%E5%AF%A9%E5%88%A4\" target=\"_blank\">魔法少女的魔女审判</a>》的喜多南与《尸体派对》的祁答院慎共同制作，同样是一款视觉小说冒险游戏。故事讲述主角「绵贯咲夜」和其他9 名少女在一座神社中，每人的一只眼睛都长出花，而负责照顾他们的女孩「梦见」现身向他们解释，他们是被神孕花选中的魔法少女，每晚8 时，都要选出一名少女举行仪式，将少女吊死在仪式上献祭给神孕花，少女们将为了存活而互相残杀。</p><p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;ADV《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E4%B8%BB%E6%92%AD%E5%B0%91%E5%A5%B3%E7%9A%84%E7%A7%98%E5%AF%86%E5%B8%B3%E8%99%9F%E8%BF%B7%E5%AE%AE\" target=\"_blank\" style=\"background-color: rgb(255, 255, 255);\">主播少女的秘密帐号迷宫</a>》以病娇萌、分身帐号、乐队少女为主题，讲述主角「灯野霓虹」和他的少女乐队「Rag Drops」，被困在实体化的分身帐号迷宫中，除了要想办法逃出去，还得揪出使用分身帐号四处恶意传播的人。</p><p>&nbsp;<span style=\"font-size: 14px;\">&nbsp; &nbsp;&nbsp;</span>《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%AD%94%E6%B3%95%E5%B0%91%E5%A5%B3%E7%9A%84%E9%AD%94%E5%A5%B3%E5%AF%A9%E5%88%A4\" target=\"_blank\" style=\"background-color: rgb(255, 255, 255);\">魔法少女的魔女审判</a>》已在Steam 平台上市，预计2026 年推出Switch 版；《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%AD%94%E6%B3%95%E5%B0%91%E5%A5%B3%E7%9A%84%E5%9B%A0%E7%BF%92%E6%9D%91\" target=\"_blank\" style=\"background-color: rgb(255, 255, 255);\">魔法少女的因习村</a>》与《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E4%B8%BB%E6%92%AD%E5%B0%91%E5%A5%B3%E7%9A%84%E7%A7%98%E5%AF%86%E5%B8%B3%E8%99%9F%E8%BF%B7%E5%AE%AE\" target=\"_blank\" style=\"background-color: rgb(255, 255, 255);\">主播少女的秘密帐号迷宫</a>》于2026 年在Steam 平台发售。</p>',1,'http://localhost:8080/upload/1767338178377.png','','2026-01-02 15:17:03','2026-01-02 15:17:03'),(30,'知名《英雄联盟》选手Faker 获颁韩国体育界最高荣誉「青龙勋章」','<p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;韩国报导指出，知名《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E8%8B%B1%E9%9B%84%E8%81%AF%E7%9B%9F\" target=\"_blank\">英雄联盟</a>》中路选手李相赫（Faker）今（2）日获颁韩国体育界最高荣誉的勋章「青龙勋章」。</p><p>&nbsp;</p><p>　　「青龙勋章」是韩国体育界最高荣誉的勋章，以表彰对国家体育发展有杰出贡献的人，韩国足球明星孙兴慜就曾在2022 年获得此荣誉。</p><p>&nbsp;</p><p>　　根据<a href=\"https://www.hankookilbo.com/News/Read/A2026010215340001750\" target=\"_blank\">韩国媒体报导</a>指出，韩国总统李在明今日在青瓦台新年招待会上，颁发青龙勋章给知名《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E8%8B%B1%E9%9B%84%E8%81%AF%E7%9B%9F\" target=\"_blank\">英雄联盟</a>》中路选手Faker。</p><p>&nbsp;</p><ul><li style=\"text-align:center;\"><figcaption><img src=\"https://p2.bahamut.com.tw/B/2KU/65/930cff81d068b6b37efbbbcacb1x1jl5.JPG?v=1767337838645\" alt=\"image\"/></figcaption><figure>照片截自<a href=\"https://www.hankookilbo.com/News/Read/A2026010215340001750\" target=\"_blank\">韩国日报</a></figure></li></ul><p>　　身为T1 战队的中路选手，Faker 一直以来以其卓越高超的技巧著称，而且经常秀出足以扭转战局的操作，为他赢得了「不死大魔王」这个绰号。他以个人技巧与对战中的领导能力，带领队伍夺下无数胜利，今年更与队友再次夺下《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E8%8B%B1%E9%9B%84%E8%81%AF%E7%9B%9F\" target=\"_blank\">英雄联盟</a>》世界冠军宝座，不仅是连续三年的冠军荣耀，同时是他个人第六冠。</p>',2,'http://localhost:8080/upload/1767338346562.png','','2026-01-02 15:19:21','2026-01-02 15:19:42'),(31,'Lasengle 社长小野义德发表新年问候强调《FGO》第二部最终章并非结束、今后将持续努力','<p>&nbsp;&nbsp;&nbsp;&nbsp;株式会社Aniplex 全资子公司，株式会社Lasengle 社长小野义德于2026 年1 月1 日发表了「小野义德的《社长的办公桌》第51 回【新年问候】（暂译，小野义徳の『社长の机』第51 回【新年のご挨拶】）」。他首先在文中回顾了《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=Fate%2FGrand+Order\" target=\"_blank\">Fate/Grand Order</a>》在2025 年中做出的全新尝试，并表示2025 年底推出的《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=Fate%2FGrand+Order\" target=\"_blank\">Fate/Grand Order</a>》第二部最终章是作品走过的10 年历史之中重要的里程碑，也是划下重大段落的一刻。不过这并非结束，今后Lasengle 也将持续与《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=Fate%2FGrand+Order\" target=\"_blank\">Fate/Grand Order</a>》一同前行，同时感谢御主们的支持。</p><p>&nbsp;</p><h3>小野义德的《社长的办公桌》第51 回【新年问候】：</h3><p>&nbsp;</p><p><i>　　新年快乐。</i></p><p>&nbsp;</p><p><i>　　今年也请多多支持《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=Fate%2FGrand+Order\" target=\"_blank\">Fate/Grand Order</a>》以及Lasengle。</i></p><p>&nbsp;</p><p><i>　　去年年底推出的《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=Fate%2FGrand+Order\" target=\"_blank\">Fate/Grand Order</a>》第二部最终章，不知道各位感受如何呢？ 在《FGO》这个作品走过的10 年历史之中，那是一个重要的里程碑，也是划下重大段落的一刻。 Lasengle 的开发与营运团队全体成员，为了能将「更加强烈的体验」带给各位御主，直到最后一刻都全力以赴。</i></p><p>&nbsp;</p><p><i>　　回想起来，自8 月上旬在「FGO Fes.」发表第二部最终章的推出日期后，到迎来12 月20 日，真的一转眼就过去了。</i></p><p>&nbsp;</p><p><i>　　2025 年的FGO PROJECT，其实早在「FGO Fes.」正式发表之前，就已经展开了各式各样的尝试。</i></p><p>&nbsp;</p><p><i>　　在「OVER THE SAME SKY」的全国巡回广告企划中，以「如果从者们造访日本47 都道府县的名胜景点，会是什么样子？」为概念，延续自5 周年「under the same sky」以来的形式，再次与全国各地的御主们建立了接触的机会。</i></p><p>&nbsp;</p><p><i>　　此外，「<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=Fate%2FGrand+Order\" target=\"_blank\">Fate/Grand Order</a>&nbsp;Servant Art Chronicle－最终再临展－」也于7 月至8 月在东京举办，并于10 月至11 月在大阪展出。</i></p>',1,'http://localhost:8080/upload/1767338617516.png','','2026-01-02 15:23:38','2026-01-02 15:23:38'),(32,'2025年全球票房：《哪吒之魔童降世2》、《疯狂动物城2》和《鬼灭之刃：无限城堡》是年度最卖座的动画电影','<p>随着一年即将结束，我们现在有了美国和全球的预估票房总数。不出所料，&nbsp;<em>哪吒2</em>,&nbsp;<em>疯狂动物城 2</em>&nbsp;和&nbsp;<em>鬼灭之刃：鬼灭之刃无限城</em>&nbsp;最终，全球年度最佳动画电影前三名诞生了，而全州范围内，最佳动画片前三名则分别属于……&nbsp;<em>疯狂动物城 2、鬼灭之刃：鬼灭之刃</em>&nbsp;和<em>&nbsp;木法沙：狮子王。</em>&nbsp;当然，美国十大排行榜也主要由以下歌曲占据：&nbsp;<em>《我的世界大电影》、《星际宝贝》、《超人》、《侏罗纪世界：重生》、《魔法坏女巫》、《罪人》、《神奇四侠》、《驯龙高手》和《阿凡达：火与灰烬》。&nbsp;</em>——所有这些都大量运用了CG动画和视觉特效来讲述故事。<em>.</em></p><p>除了迪士尼之外，该公司还拥有今年四部热门动画电影（<em>《疯狂动物城2》、《木法沙：狮王》、《艾利欧与莫阿娜2》</em>梦工厂动画也凭借两部重磅影片取得了不错的成绩。&nbsp;<em>狗人</em>&nbsp;（$ 97.9百万）和&nbsp;<em>坏家伙们2</em>&nbsp;（8260万美元）分别位列美国排行榜第四和第五名，而总部位于犹他州的独立工作室Angel（前身为Angel Studios）专注于众筹和宗教题材作品，其两部圣经题材动画电影也取得了令人瞩目的成绩。&nbsp;<em>万王之王</em>&nbsp;（排名第七）票房达 6070 万美元，并凭借圣诞热门歌曲大获成功&nbsp;<em>David&nbsp;</em>以9万美元的票房位列第九。派拉蒙影业的海底英雄海绵宝宝的新电影自52.4月18日上映以来，票房已达38万美元，表现不俗。值得注意的是，虽然&nbsp;<em>哪吒2</em>&nbsp;尽管成为2025年全球最卖座的动画电影，但它在美国票房仅收获23.2万美元，位列动画电影票房榜第12位（如下）。&nbsp;<em>蓝精灵</em>&nbsp;在年度票房总排名中位列第 11 位（真人电影和动画电影），位列第 70 位。</p><p>相关票房新闻：&nbsp;<em>疯狂动物城 2</em>&nbsp;这部电影以1.46亿美元的全球票房成为迪士尼影史上票房最高的电影。影片上映仅17天就突破了1亿美元大关，成为史上最快达到这一里程碑的PG级电影。此前的纪录保持者是……&nbsp;<em>冷冻2</em>该片在2019年斩获1.45亿美元票房。这部电影在美国本土票房超过333亿美元，在其他地区票房达1.13亿美元。2025年，只有另外两部电影的票房突破了10亿美元大关：迪士尼的真人版电影&nbsp;<em>Lilo＆Stitch</em>&nbsp;翻拍版（1.03亿美元）；以及中国的&nbsp;<em>哪吒2</em>该片全球票房超过 2.2 亿美元。</p>',3,'http://localhost:8080/upload/1767338986779.jpg','','2026-01-02 15:29:57','2026-01-02 15:29:57'),(33,'《2.5 次元的誘惑 天使們的舞台》推出理理慶典轉蛋【蒼天與慈愛】莉莉艾露（衛生小隊）天乃理理沙','<p>&nbsp;&nbsp;&nbsp;&nbsp;由 Aiming（艾鳴）開發製作的電視動畫電視動畫《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=2.5%E6%AC%A1%E5%85%83%E7%9A%84%E8%AA%98%E6%83%91\">2.5次元的誘惑</a>》延伸智慧型手機遊戲《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=2.5%20%E6%AC%A1%E5%85%83%E7%9A%84%E8%AA%98%E6%83%91%20%E5%A4%A9%E4%BD%BF%E5%80%91%E7%9A%84%E8%88%9E%E5%8F%B0\">2.5 次元的誘惑 天使們的舞台</a>》，官方在 1 日這天推出理理慶典轉蛋【蒼天與慈愛】莉莉艾露（衛生小隊）天乃理理沙。</p><p>　　自 1 月 1 日推出的理理慶典轉蛋角色【蒼天與慈愛】莉莉艾露（衛生小隊）天乃理理沙，是名莉莉艾露外傳主題 SS 快樂（紅）屬性角色，於理理慶典轉蛋中 SSR 角色出現率提升為 4 %。</p><p><br/></p><p><img src=\"https://www.ririsa-riristage.com/wp-content/uploads/D4k7TQwgRB_2.jpg\"/></p><p><br/></p><p>　　為紀念理理慶典轉蛋角色【蒼天與慈愛】莉莉艾露（衛生小隊）天乃理理沙 登場，決定實施理理慶典舉辦紀念任務，期限內完成任務可獲得提升數值限定稱號「【蒼天與慈愛】莉莉艾露（衛生小隊）天乃理理沙亞」與理理慶典轉蛋券。</p>',3,'http://localhost:8080/upload/1767339087559.jpg','','2026-01-02 15:31:50','2026-01-02 15:31:50'),(34,'動畫《不時輕聲地以俄語遮羞的鄰座艾莉同學 第二季》釋出 2026 年新年視覺圖！','<p>&nbsp;&nbsp;&nbsp;&nbsp;改編自 燦々SUN 所著、ももこ 擔任插畫、預計 2026 年開始播映的電視動畫《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E4%B8%8D%E6%99%82%E8%BC%95%E8%81%B2%E5%9C%B0%E4%BB%A5%E4%BF%84%E8%AA%9E%E9%81%AE%E7%BE%9E%E7%9A%84%E9%84%B0%E5%BA%A7%E8%89%BE%E8%8E%89%E5%90%8C%E5%AD%B8%20%E7%AC%AC%E4%BA%8C%E5%AD%A3\">不時輕聲地以俄語遮羞的鄰座艾莉同學 第二季</a>》。為慶祝 2026 年新的一年的到來，官方也在 1 日這天釋出全新繪製的 2026 年新年視覺圖。<br/></p><p>　　「И наменятоже обрати внимание.」「啊？妳說什麼？」「沒有啊？我只是說『這傢伙真的很蠢』。」「可以別用俄語罵我嗎？」坐在我旁邊座位的絕世銀髮美少女艾莉，輕輕露出誇耀勝利的笑容……然而實際上不是這樣。她剛才說的俄語是：「理我一下啦！」其實我──久世政近的俄語聽力達到母語水準。毫不知情的艾莉同學，今天也以甜蜜的俄語表現嬌羞的一面，害我止不住笑意？全校學生心目中的女神，才貌雙全俄羅斯美少女和我的青春戀愛喜劇！</p>',3,'http://localhost:8080/upload/1767339152507.jpg','','2026-01-02 15:32:33','2026-01-02 15:32:33'),(35,'楠木灯公布结婚喜讯对象为学生时期便持续交往至今的圈外人士','<p>&nbsp;&nbsp;&nbsp;&nbsp;人气声优楠木灯（楠木ともり）稍早公开了结婚喜讯，交往对象为学生时期便交往至今的圈外人士。</p><p>　　楠木灯为目前一线人气声优，《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E5%88%80%E5%8A%8D%E7%A5%9E%E5%9F%9F%E5%A4%96%E5%82%B3+Gun+Gale+Online\" target=\"_blank\">刀剑神域外传Gun Gale Online</a>》的莲、《<a href=\"http://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=Love%20Live%EF%BC%81%E8%99%B9%E5%92%B2%E5%AD%B8%E5%9C%92%E5%AD%B8%E5%9C%92%E5%81%B6%E5%83%8F%E5%90%8C%E5%A5%BD%E6%9C%83\" target=\"_blank\">Love Live！虹咲学园学园偶像同好会</a>》的优木雪菜，以及《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%8F%88%E9%8B%B8%E4%BA%BA\" target=\"_blank\">链锯人</a>》真纪真等众多角色皆由她诠释演出。不仅在配音领域有着出色表现，楠木灯在2019 年时也以歌手身分正式出道。过去她曾受木棉花以及羚邦邀请来台参与活动，并且在今年与众多歌手共同于「LisAni！LIVE TAIPEI 2025」登台演出。</p><p>&nbsp;</p><p>　　稍早楠木灯于个人X 公开了结婚喜讯，文中除了祝福大家新年快乐外，她也向大家公开自己的结婚对象是从学生时期便交往至今的圈外人士，并请大家不要做过多的臆测。同时，楠木灯表示，工作将会用跟以往一样的心态面对，也希望能够藉由此一契机进一步成长。文末不仅感谢大家一直以来对她的支持，同时也表示自己绝对不会忘记这份感谢之情。</p>',4,'http://localhost:8080/upload/1767339247106.png','','2026-01-02 15:34:13','2026-01-02 15:34:13'),(36,'声优梶原岳人与山田麻莉奈共同宣布结婚喜讯','<p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;声优得梶原岳人与山田麻莉奈，今（31）日共同宣布了结婚喜讯。</p><p>　　梶原岳人过去曾饰演《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%BB%91%E8%89%B2%E4%BA%94%E8%91%89%E8%8D%89\" target=\"_blank\">黑色五叶草</a>》亚斯塔、《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E7%82%8E%E7%82%8E%E6%B6%88%E9%98%B2%E9%9A%8A\" target=\"_blank\">炎炎消防队</a>》森罗日下部、《<a href=\"http://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E5%8F%A4%E8%A6%8B%E5%90%8C%E5%AD%B8%E6%98%AF%E6%BA%9D%E9%80%9A%E9%AD%AF%E8%9B%87%E3%80%82\" target=\"_blank\">古见同学是沟通鲁蛇。</a>》只野仁人等角色，而山田麻莉奈最早则是以HKT 候补生的形式踏入演艺圈，随后才转移至声优经纪公司展开声优活动。除了曾与其她声优共组团体外，也曾参与过多部动画作品配音。</p><p>&nbsp;</p><p>　　今日两人共同发表了结婚喜讯，并表示虽然两人都仍有许多不成熟的地方，但他们将会将感谢之情牢记于心。未来也会继续精进演技，借此回报作品。同时，在山田麻莉奈的文中也有提到，目前小孩已经顺利诞生，未来她会同时作为一名演员以及人母，重视着每一天，一步步向前迈进。</p>',4,'http://localhost:8080/upload/1767339358039.png','','2026-01-02 15:36:18','2026-01-02 15:36:18'),(37,'星野源在任天堂博物馆热唱「创造」作为红白歌合战特别演出','<p>&nbsp;&nbsp;&nbsp;&nbsp;創作歌手星野源今日（12/31）以「特別企劃」身分參加「第 76 回 NHK 紅白歌合戰」，從位於京都府宇治市的「任天堂博物館（Nintendo Museum）」帶來特別舞台演出。</p><p>　　今年迎來個人出道 15 週年的星野源，此次為第 11 次登上 NHK 紅白歌合戰舞台，他以事前錄影形式演唱了收錄於專輯《Gen》、同時也是專輯製作原點之一的歌曲〈創造〉，這首歌同時也曾作為全球知名遊戲《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E8%B6%85%E7%B4%9A%E7%91%AA%E5%88%A9%E6%AD%90%E5%85%84%E5%BC%9F\" target=\"_blank\">超級瑪利歐兄弟</a>》35 週年紀念企劃的主題曲。　　</p><p>　　值得一提的是，演出的拍攝場地正是由任天堂將宇治小倉工廠改建而成的「任天堂博物館」，該博物館收藏並展示了任天堂歷年來的娛樂與遊戲發展歷史，這也是第一次有音樂人到此地進行表演<span style=\"font-size: 14px;\">&nbsp;</span></p><p><span style=\"font-size: 14px;\">　本次舞台也呼應了的歷史軌跡，透過星野源充滿「玩心」與「創作樂趣」的演出形式，呈現跨越音樂與遊戲文化的特別演出。星野源在表演中除了與《</span><a href=\"http://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E8%B6%85%E7%B4%9A%E7%91%AA%E5%88%A9%E6%AD%90%E5%85%84%E5%BC%9F\" target=\"_blank\" style=\"background-color: rgb(255, 255, 255);\">超級瑪利歐兄弟</a>》音樂作曲家近藤浩志共演外，由於收錄時適逢任天堂博物館舉行《<a href=\"http://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E8%B6%85%E7%B4%9A%E7%91%AA%E5%88%A9%E6%AD%90%E5%85%84%E5%BC%9F\" target=\"_blank\" style=\"background-color: rgb(255, 255, 255);\">超級瑪利歐兄弟</a>》40 週年慶祝活動，也可以看到期間限定的特別點燈畫面。</p>',4,'http://localhost:8080/upload/1767339511657.png','','2026-01-02 15:39:19','2026-01-02 15:39:19'),(38,'《魔法科高中的劣等生四叶继承篇》宣布2026 年5 月8 日在日本上映主视觉图、特报影片公开','<div><ul><li>&nbsp;&nbsp;&nbsp;&nbsp;改编自佐岛勤所著、石田可奈绘制插画、预计自2026 年于日本戏院上映的《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E5%8A%87%E5%A0%B4%E7%89%88%20%E9%AD%94%E6%B3%95%E7%A7%91%E9%AB%98%E4%B8%AD%E7%9A%84%E5%8A%A3%E7%AD%89%E7%94%9F%20%E5%9B%9B%E8%91%89%E7%B9%BC%E6%89%BF%E7%AF%87\" target=\"_blank\" style=\"background-color: rgb(255, 255, 255);\">剧场版魔法科高中的劣等生四叶继承篇</a>》。官方就在27 日这天正式告知剧场版将自2026 年5 月8 日于日本戏院上映，并释出剧场版的首波主视觉图和首波特报影片。</li></ul></div><p><br/></p><p><img src=\"https://p2.bahamut.com.tw/B/2KU/20/89db7d66dcc38e9e5a54d84a1f1x0qk5.JPG\" alt=\"image\"/></p><p><br/>　　此外，自2026 年1 月9 日起也将于日本各上映戏院开始贩售首波附赠特典「首波主视觉图A3 透明海报」的电影预售票。如有兴趣的，可自行前往<a href=\"https://t.co/7pRBOQCslg\" target=\"_blank\">官方网站</a>进行查询。<br/><br/></p><p><img src=\"https://p2.bahamut.com.tw/B/2KU/21/80d8b4a77830e2b2a5a3f0033e1x0ql5.JPG\" alt=\"image\"/></p><p><br/>　　「四叶继承篇」为《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E9%AD%94%E6%B3%95%E7%A7%91%E9%AB%98%E4%B8%AD%E7%9A%84%E5%8A%A3%E7%AD%89%E7%94%9F\" target=\"_blank\">魔法科高中的劣等生</a>》的人气章节，故事描述司波深雪收到四叶本家寄送的邀请函，受邀参加四叶一族有力人士齐聚一堂的新年聚会「庆春会」。这意味着当天将会指名四叶家下任当家。内心想着「要是获选为继承人，哥哥也不用甘于屈居幕后。」「站上下任当家的地位，肯定会配上合适的『未婚夫』。」的深雪心乱如麻。<br/><br/>　　到了「庆春会」前晚，达也等人抵达四叶本家之后，现任当家四叶真夜亲口告知「深雪不是达也的妹妹」这个震撼的「谎言」。这代表深雪可以将哥哥视为恋爱对象。深雪究竟会——？<br/><br/></p><p>&nbsp;</p>',3,'http://localhost:8080/upload/1767339803013.png','','2026-01-02 15:43:23','2026-01-02 15:43:23'),(39,'《JOJO 的奇妙冒险》动画正版授权新作《JOJO 的奇妙冒险黄金赞歌》首度公开实机宣传影片','<p>&nbsp;&nbsp;&nbsp;&nbsp;由MOONGames（明月互动工作室）开发、《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=JOJO+%E7%9A%84%E5%A5%87%E5%A6%99%E5%86%92%E9%9A%AA\" target=\"_blank\">JOJO 的奇妙冒险</a>》系列动画正版授权手机游戏新作《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=JOJO+%E7%9A%84%E5%A5%87%E5%A6%99%E5%86%92%E9%9A%AA+%E9%BB%83%E9%87%91%E8%AE%9A%E6%AD%8C\" target=\"_blank\">JOJO 的奇妙冒险黄金赞歌</a>》近日释出最新实机PV 宣传影片，同步公开概念预告网站，并预告近期将在中国展开测试。</p><p><br/></p><p>　　官方表示，《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=JOJO+%E7%9A%84%E5%A5%87%E5%A6%99%E5%86%92%E9%9A%AA+%E9%BB%83%E9%87%91%E8%AE%9A%E6%AD%8C\" target=\"_blank\">JOJO 的奇妙冒险黄金赞歌</a>》是一款3D 策略卡牌新作，玩家将可在此重温乔斯达家族历经百年、与命运博弈的故事，看到历代JOJO 与他们的伙伴同阵作战，沉浸式感受每一场或热血或悲壮的战斗，重温每一个刻在记忆中的名场面。</p><p><br/></p><p>　　官方指出，在玩法内容上力求做到更深层的还原，将剧情内容和玩法进行深度绑定，《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=JOJO+%E7%9A%84%E5%A5%87%E5%A6%99%E5%86%92%E9%9A%AA+%E9%BB%83%E9%87%91%E8%AE%9A%E6%AD%8C\" target=\"_blank\">JOJO 的奇妙冒险黄金赞歌</a>》希望3D 策略卡牌也能带来独属于JOJO 的热血智斗体验。</p>',2,'http://localhost:8080/upload/1767339895682.png','','2026-01-02 15:45:15','2026-01-02 15:45:15'),(40,'《約會大作戰》系列最新手機遊戲《約會大作戰：Love Limit Break》曝光 於日本展開事前預約','<p>&nbsp;&nbsp;&nbsp;&nbsp;CLYRE, Inc. 於近日公布熱門電視動畫《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E7%B4%84%E6%9C%83%E5%A4%A7%E4%BD%9C%E6%88%B0+DATE+A+LIVE\" target=\"_blank\">約會大作戰 DATE A LIVE</a>》改編的新款智慧型手機遊戲《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E7%B4%84%E6%9C%83%E5%A4%A7%E4%BD%9C%E6%88%B0%EF%BC%9ALove+Limit+Break\" target=\"_blank\">約會大作戰：Love Limit Break</a>（デート ア ライブ：ラブリミットブレイク）》的情報，並同步於日本開放 Google Play 事前預約。</p><p><br/></p><p>　　《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E7%B4%84%E6%9C%83%E5%A4%A7%E4%BD%9C%E6%88%B0+DATE+A+LIVE\" target=\"_blank\">約會大作戰 DATE A LIVE</a>》原作是由富士見 Fantasia 文庫出版、橘公司所著的輕小說。其故事描述，「精靈」──是毀滅世界的災難，能阻止精靈的方法有兩種，殲滅或是對話。平凡的高中生五河士道所選擇的方法是與精靈約會，並讓她迷戀上自己！？人類的命運託付在五河士道身上，新世代男女愛情故事終於揭幕。</p><p>&nbsp;</p><p>　　官方表示，本作是款再現了電視動畫《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E7%B4%84%E6%9C%83%E5%A4%A7%E4%BD%9C%E6%88%B0+DATE+A+LIVE\" target=\"_blank\">約會大作戰 DATE A LIVE</a>》世界觀的養成模擬遊戲。玩家將扮演主角・五河士道，透過與精靈們「約會」來收集她們的回憶，並培養她們。約會能否成功會受玩家的選擇影響，能不能讓精靈獲得善於「戰鬥」的「成長」，全由玩家決定。另外，本作也預定收錄多種遊戲原創要素與全新插圖。</p>',2,'http://localhost:8080/upload/1767339955792.png','','2026-01-02 15:46:21','2026-01-02 15:46:21'),(41,'【模型】GSAS《文豪Stray Dogs》中原中也 浴衣Ver. 預計2027年02月販售','<p><img src=\"https://truth.bahamut.com.tw/s01/202512/4b2e31026b56a4cbbe676a5e2a909779.JPG\"/></p>',4,'http://localhost:8080/upload/1767340261838.png','','2026-01-02 15:51:14','2026-01-02 15:51:14'),(42,'《少女與戰車 更加相親相愛作戰！》釋出第二幕主視覺圖與預告影片 ','<p>&nbsp;&nbsp;&nbsp;&nbsp;以戰車競技為主題的原創動畫《少女與戰車》，繼日前宣布《少女與戰車 更加相親相愛作戰！》改編動畫的消息後，日前宣布動畫將以全四幕的方式上映，官方在26日釋出第二幕主視覺圖與預告影片，預定將在 2026年 1月 30日於日本上映。</p>',3,'http://localhost:8080/upload/1767340502447.png','','2026-01-02 15:55:13','2026-01-02 15:55:13'),(43,'《怪兽8 号THE GAME》迎接2026 年全新游戏原创★5 角色「王美星」登场','<p>&nbsp;&nbsp;&nbsp;&nbsp;由Akatsuki Games、TOHO 以及Production IG, 共同制作的智慧型手机与PC 游戏《<a href=\"https://acg.gamer.com.tw/search.php?encode=utf8&amp;kw=%E6%80%AA%E7%8D%B8+8+%E8%99%9F+THE+GAME\" target=\"_blank\">怪兽8 号THE GAME</a>》今日宣布推出全新主线剧情7 章，除了新章活动等相关活动外，游戏原创角色★5［才貌双全的谈判专家］王美星也终于登场。此外，为了庆祝游戏首次迎接跨年，官方更祭出「每天8 次免费转蛋」、市川雷诺与［限定］四之宫莎冈的Pick Up 转蛋，以及付费限定★5 必中转蛋等内容。</p>',2,'http://localhost:8080/upload/1767340765925.png','','2026-01-02 15:59:29','2026-01-02 15:59:29'),(44,'橡子共和国登台10 周年活动开跑台湾独家满额礼1/1 起连续三个月发送','<p>吉卜力工作室周边商品专卖店「橡子共和国」登台正式满10 周年。 10 周年特别活动将自2026 年1 月1 日起，推出台湾独家的满额礼，三款「10 周年纪念金属徽章」，连续三个月接力登场。活动期间，于橡子共和国门市或线上商店消费，单笔满1,000 元即获赠乙个（不累赠，数量有限送完为止）。全台门市进行中的「收集橡子大作战」集章活动，好评加码延长至2026 年1 月31 日，加印赠送专用纪念明信片，欢迎更多粉丝循着橡子的轨迹收集回忆，享受套色印章的乐趣。</p>',1,'http://localhost:8080/upload/1767340827387.png','','2026-01-02 16:00:37','2026-01-02 16:00:37'),(45,'宝可梦公司回顾在台发展轨迹透露台北中心已可媲美日本中型店面','<p>《宝可梦》品牌将在今年（2026 年）2 月27 日正式迈入30 周年，The Pokémon Company 日前在台举办闭门媒体交流会，会中除了介绍《宝可梦》系列的品牌发展历史外，亦回顾多年来在台湾经营的轨迹，同时也整理介绍了2026 年的已知新作与大型活动。</p>',2,'http://localhost:8080/upload/1767340925521.png','','2026-01-02 16:02:07','2026-01-02 16:02:07');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `nickname` varchar(50) DEFAULT NULL,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像地址',
  `role` varchar(20) NOT NULL DEFAULT 'user' COMMENT '用户角色：admin / user',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (3,'123','123','123','2026-01-02 16:49:01',NULL,'user'),(4,'1234','1234','1234','2026-01-02 16:59:42',NULL,'user');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-13 21:33:22
