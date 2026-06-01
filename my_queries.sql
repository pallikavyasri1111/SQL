-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: sampledb
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `event_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `description` text,
  `city` varchar(100) NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `status` enum('upcoming','completed','cancelled') DEFAULT NULL,
  `organizer_id` int DEFAULT NULL,
  PRIMARY KEY (`event_id`),
  KEY `organizer_id` (`organizer_id`),
  CONSTRAINT `events_ibfk_1` FOREIGN KEY (`organizer_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (1,'tech innovators meetup','a meetup for tech enthusiasts','new york','2025-06-10 10:00:00','2025-06-10 16:00:00','upcoming',1),(2,'ai & ml conference','conference on ai and ml advancements','chicago','2025-05-15 09:00:00','2025-05-15 17:00:00','completed',3),(3,'frontend development bootcamp','hands-on training on frontend tech','los angeles','2025-07-01 10:00:00','2025-07-03 16:00:00','upcoming',2);
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `feedback_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `event_id` int DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `comments` text,
  `feedback_date` date NOT NULL,
  PRIMARY KEY (`feedback_id`),
  KEY `user_id` (`user_id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `feedback_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`),
  CONSTRAINT `feedback_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES (1,3,2,4,'great insights!','2025-05-16'),(2,4,2,5,'very informative.','2025-05-16'),(3,2,1,3,'could be better.','2025-06-11');
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registrations`
--

DROP TABLE IF EXISTS `registrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registrations` (
  `registration_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `event_id` int DEFAULT NULL,
  `registration_date` date NOT NULL,
  PRIMARY KEY (`registration_id`),
  KEY `user_id` (`user_id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `registrations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `registrations_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registrations`
--

LOCK TABLES `registrations` WRITE;
/*!40000 ALTER TABLE `registrations` DISABLE KEYS */;
INSERT INTO `registrations` VALUES (1,1,1,'2025-05-20'),(2,2,1,'2025-05-22'),(3,3,2,'2025-05-10'),(4,4,3,'2025-06-25'),(5,5,3,'2025-06-28');
/*!40000 ALTER TABLE `registrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resources`
--

DROP TABLE IF EXISTS `resources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resources` (
  `resource_id` int NOT NULL AUTO_INCREMENT,
  `event_id` int DEFAULT NULL,
  `resource_type` enum('pdf','image','link') DEFAULT NULL,
  `resource_url` varchar(255) NOT NULL,
  `uploaded_at` datetime NOT NULL,
  PRIMARY KEY (`resource_id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `resources_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resources`
--

LOCK TABLES `resources` WRITE;
/*!40000 ALTER TABLE `resources` DISABLE KEYS */;
INSERT INTO `resources` VALUES (1,1,'pdf','https://portal.com/resources/tech_meetup_agenda.pdf','2025-05-01 10:00:00'),(2,2,'image','https://portal.com/resources/ai_poster.jpg','2025-04-20 09:00:00'),(3,3,'link','https://portal.com/resources/html5_docs','2025-06-25 15:00:00');
/*!40000 ALTER TABLE `resources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `session_id` int NOT NULL AUTO_INCREMENT,
  `event_id` int DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `speaker_name` varchar(100) NOT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  PRIMARY KEY (`session_id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES (1,1,'opening keynote','dr. tech','2025-06-10 10:00:00','2025-06-10 11:00:00'),(2,1,'future of web dev','alice johnson','2025-06-10 11:30:00','2025-06-10 12:30:00'),(3,2,'ai in healthcare','charlie lee','2025-05-15 09:00:00','2025-05-15 10:30:00'),(4,3,'intro to html5','bob smith','2025-07-01 10:00:00','2025-07-01 12:00:00');
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `registration_date` date NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'alice johnson','alice@example.com','new york','2024-12-01'),(2,'bob smith','bob@example.com','los angeles','2024-12-05'),(3,'charlie lee','charlie@example.com','chicago','2024-12-10'),(4,'diana king','diana@example.com','new york','2025-01-15'),(5,'ethan hunt','ethan@example.com','los angeles','2025-02-01');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-29  9:28:24


C:\Users\CVR>mysql -u root -p
Enter password: ******
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 19
Server version: 8.0.46 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> select * from events;
ERROR 1046 (3D000): No database selected
mysql> use sampledb;
Database changed
mysql> select * from events;
+----------+-------------------------------+--------------------------------------+-------------+---------------------+---------------------+-----------+--------------+
| event_id | title                         | description                          | city        | start_date          | end_date            | status    | organizer_id |
+----------+-------------------------------+--------------------------------------+-------------+---------------------+---------------------+-----------+--------------+
|        1 | tech innovators meetup        | a meetup for tech enthusiasts        | new york    | 2025-06-10 10:00:00 | 2025-06-10 16:00:00 | upcoming  |            1 |
|        2 | ai & ml conference            | conference on ai and ml advancements | chicago     | 2025-05-15 09:00:00 | 2025-05-15 17:00:00 | completed |            3 |
|        3 | frontend development bootcamp | hands-on training on frontend tech   | los angeles | 2025-07-01 10:00:00 | 2025-07-03 16:00:00 | upcoming  |            2 |
+----------+-------------------------------+--------------------------------------+-------------+---------------------+---------------------+-----------+--------------+
3 rows in set (0.02 sec)

mysql> select e.event_id,e.title from events e join registrations r on e.event_id=r.event_id join feedback f on r.event_id=f.event_id not in(select f.event_id from feedback f);
Empty set (0.01 sec)

mysql> select e.event_id from events e join registrations r on e.event_id=r.event_id join feedback f on r.event_id=f.event_id not in(select f.event_id from feedback f);
Empty set (0.00 sec)

mysql> select e.event_id from events e join registrations r on e.event_id=r.event_id join feedback f on r.event_id=f.event_id where e.event_id not in(select f.event_id from feedback f);
Empty set (0.00 sec)

mysql> select e.event_id,e.title from events e where e.event_id not in (select f.event_if from feedback f);
ERROR 1054 (42S22): Unknown column 'f.event_if' in 'field list'
mysql> select e.event_id,e.title from events e where e.event_id not in (select f.event_id from feedback f);
+----------+-------------------------------+
| event_id | title                         |
+----------+-------------------------------+
|        3 | frontend development bootcamp |
+----------+-------------------------------+
1 row in set (0.00 sec)

mysql> select registration_date, count(user_id) as new_users
    -> from users
    -> where registration_date >= curdate() - interval 7 day
    -> group by registration_date
    -> order by registration_date;
Empty set (0.01 sec)

mysql> select registration_date, count(user_id) as new_users from users;
ERROR 1140 (42000): In aggregated query without GROUP BY, expression #1 of SELECT list contains nonaggregated column 'sampledb.users.registration_date'; this is incompatible with sql_mode=only_full_group_by
mysql> select registration_date, count(user_id) as new_users from users group by registration_date;
+-------------------+-----------+
| registration_date | new_users |
+-------------------+-----------+
| 2024-12-01        |         1 |
| 2024-12-05        |         1 |
| 2024-12-10        |         1 |
| 2025-01-15        |         1 |
| 2025-02-01        |         1 |
+-------------------+-----------+
5 rows in set (0.00 sec)

mysql> select e.event_id, e.title, count(s.session_id) as session_count
    -> from events e
    -> join sessions s on e.event_id = s.event_id
    -> group by e.event_id, e.title
    -> having count(s.session_id) = (
    ->     select max(session_total)
    ->     from (
    ->         select count(s2.session_id) as session_total
    ->         from events e2
    ->         join sessions s2 on e2.event_id = s2.event_id
    ->         group by e2.event_id
    ->     ) as subquery
    -> );
+----------+------------------------+---------------+
| event_id | title                  | session_count |
+----------+------------------------+---------------+
|        1 | tech innovators meetup |             2 |
+----------+------------------------+---------------+
1 row in set (0.01 sec)

mysql> select max(count(event_id)) as count from sessions group by event_id;
ERROR 1111 (HY000): Invalid use of group function
mysql> select max(event_id) as count from sessions group by event_id;
+-------+
| count |
+-------+
|     1 |
|     2 |
|     3 |
+-------+
3 rows in set (0.00 sec)

mysql> select max(event_id) as count,session_id from sessions group by event_id;
ERROR 1055 (42000): Expression #2 of SELECT list is not in GROUP BY clause and contains nonaggregated column 'sampledb.sessions.session_id' which is not functionally dependent on columns in GROUP BY clause; this is incompatible with sql_mode=only_full_group_by
mysql> select count(event_id) as count from sessions group by event_id;
+-------+
| count |
+-------+
|     2 |
|     1 |
|     1 |
+-------+
3 rows in set (0.00 sec)

mysql> select count(event_id) as count,event_id from sessions group by event_id;
+-------+----------+
| count | event_id |
+-------+----------+
|     2 |        1 |
|     1 |        2 |
|     1 |        3 |
+-------+----------+
3 rows in set (0.00 sec)

mysql> select event_id,title where event_id in(select event_id from(select count(event_id) as count,event_id from sessions group by event_id));
ERROR 1248 (42000): Every derived table must have its own alias
mysql> select event_id,title where event_id in(select event_id as eve_id from(select count(event_id) as count,event_id from sessions group by event_id));
ERROR 1248 (42000): Every derived table must have its own alias
mysql> select eve_id,title where event_id in(select event_id as eve_id from(select count(event_id) as count,event_id from sessions group by event_id));
ERROR 1248 (42000): Every derived table must have its own alias
mysql> select event_id,title from events where event_id in(select event_id from events where event_id in(select count(event_id) as count,event_id from sessions group by event_id));
ERROR 1241 (21000): Operand should contain 1 column(s)
mysql> (select event_id from events where event_id in(select count(event_id) as count,event_id from sessions group by event_id);
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '' at line 1
mysql> select event_id from events where event_id in(select count(event_id) as count,event_id from sessions group by event_id);
ERROR 1241 (21000): Operand should contain 1 column(s)
mysql> select f.avg(rating),f.event_id from feedback f join events e on f.event_id=e.event_id group by e.city;
ERROR 1630 (42000): FUNCTION f.avg does not exist. Check the 'Function Name Parsing and Resolution' section in the Reference Manual
mysql> select avg(f.rating),f.event_id from feedback f join events e on f.event_id=e.event_id group by e.city;
ERROR 1055 (42000): Expression #2 of SELECT list is not in GROUP BY clause and contains nonaggregated column 'sampledb.f.event_id' which is not functionally dependent on columns in GROUP BY clause; this is incompatible with sql_mode=only_full_group_by
mysql> select avg(f.rating) as avg_rating,f.event_id from feedback f join events e on f.event_id=e.event_id group by e.city order by avg_rating desc;
ERROR 1055 (42000): Expression #2 of SELECT list is not in GROUP BY clause and contains nonaggregated column 'sampledb.f.event_id' which is not functionally dependent on columns in GROUP BY clause; this is incompatible with sql_mode=only_full_group_by
mysql> select avg(f.rating) as avg_rating from feedback f join events e on f.event_id=e.event_id group by e.city order by avg_rating desc;
+------------+
| avg_rating |
+------------+
|     4.5000 |
|     3.0000 |
+------------+
2 rows in set (0.00 sec)

mysql> select f.event_id,avg(f.rating) as avg_rating from feedback f join events e on f.event_id=e.event_id group by e.city order by avg_rating desc;
ERROR 1055 (42000): Expression #1 of SELECT list is not in GROUP BY clause and contains nonaggregated column 'sampledb.f.event_id' which is not functionally dependent on columns in GROUP BY clause; this is incompatible with sql_mode=only_full_group_by
mysql> select e.event_id,avg(f.rating) as avg_rating from feedback f join events e on f.event_id=e.event_id group by e.city order by avg_rating desc;
ERROR 1055 (42000): Expression #1 of SELECT list is not in GROUP BY clause and contains nonaggregated column 'sampledb.e.event_id' which is not functionally dependent on columns in GROUP BY clause; this is incompatible with sql_mode=only_full_group_by
mysql> select e.city, avg(f.rating) as avg_rating
    -> from feedback f
    -> join events e on f.event_id = e.event_id
    -> group by e.city
    -> order by avg_rating desc;
+----------+------------+
| city     | avg_rating |
+----------+------------+
| chicago  |     4.5000 |
| new york |     3.0000 |
+----------+------------+
2 rows in set (0.00 sec)

mysql> select e.event_id,e.title from users u join registrations r on u.user_id=r.user_id join events e on e.event_id=r.event_id where e.event_id in(select count(event_id) from registrations r) order by e.event_id desc limit 3;
Empty set (0.00 sec)

mysql> select e.event_id,e.title,count(r.registration_id) as total_reg from events e join registrations r on e.event_id=r.event_id group by e.event_id,e.title order by total_reg desc;
+----------+-------------------------------+-----------+
| event_id | title                         | total_reg |
+----------+-------------------------------+-----------+
|        1 | tech innovators meetup        |         2 |
|        3 | frontend development bootcamp |         2 |
|        2 | ai & ml conference            |         1 |
+----------+-------------------------------+-----------+
3 rows in set (0.00 sec)

mysql> mysql -u root -p sampledb < my_queries.sql
    -> ;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'mysql -u root -p sampledb < my_queries.sql' at line 1
mysql> mysql -u root -p sampledb < my_queries.sql;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'mysql -u root -p sampledb < my_queries.sql' at line 1
mysql> mysql -u root -p sampledb < my_queries.sql
    ->
    -> exit
    -> ;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'mysql -u root -p sampledb < my_queries.sql

exit' at line 1
mysql> exit
Bye

C:\Users\CVR>cd C:\ln\cognizant\SQL

C:\ln\cognizant\SQL>mysql -u root -p sampledb < my_queries.sql
Enter password: ******

C:\ln\cognizant\SQL>tee my_queries.sql;
'tee' is not recognized as an internal or external command,
operable program or batch file.

C:\ln\cognizant\SQL>mysql -u root -p sampledb
Enter password: ******
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 21
Server version: 8.0.46 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.
mysql> select e.event_id,e.title from events e join sessions s on e.event_id=s.event_id where e.event_id in(select e.event_id from events e join events e1 on e.event_id=e1.event_id where e.start_time=e1.start_time);
ERROR 1054 (42S22): Unknown column 'e.start_time' in 'where clause'
mysql> select e.event_id,e.title from events e join sessions s on e.event_id=s.event_id where s.session_id in(select s.session_id from sessions s join sessions s1 on s.session_id=s1.session_id where s.start_time=s1.start_time);
+----------+-------------------------------+
| event_id | title                         |
+----------+-------------------------------+
|        1 | tech innovators meetup        |
|        1 | tech innovators meetup        |
|        2 | ai & ml conference            |
|        3 | frontend development bootcamp |
+----------+-------------------------------+
4 rows in set (0.00 sec)

mysql> select e.event_id,e.title from events e join sessions s on e.event_id=s.event_id where s.session_id in(select s.session_id from sessions s join sessions s1 on s.session_id=s1.session_id where s.start_time=s1.start_time and s.session_id<>s1.session_id);
Empty set (0.00 sec)

mysql> select distinct e.event_id, e.title
    -> from events e
    -> join sessions s on e.event_id = s.event_id
    -> join sessions s1 on s.start_time = s1.start_time 
    ->                  and s.session_id <> s1.session_id;
Empty set (0.01 sec)

mysql> select u.user_id,u.full_name,u.email,u.city from users u join registrations r on u.user_id=r.user_id where u.registration_date>curdate()-interval 30 day;
Empty set (17.952 sec)

mysql> select u.user_id,u.full_name,u.email,u.city from users u join registrations r on u.user_id=r.user_id where u.registration_date>curdate()-interval 30 day and r.user_id=null;
Empty set (0.586 sec)

mysql> select s.speaker_name,count(s.session_id) as count from sessions s join events e on e.event_id=s.event_id group by s.speaker_name order by count;
+---------------+-------+
| speaker_name  | count |
+---------------+-------+
| dr. tech      |     1 |
| alice johnson |     1 |
| bob smith     |     1 |
| charlie lee   |     1 |
+---------------+-------+
4 rows in set (2 min 31.664 sec)

mysql> select s.speaker_name,count(s.session_id) as count from sessions s join events e on e.event_id=s.event_id group by s.speaker_name having count>1 order by count desc;
Empty set (19.830 sec)

mysql> select e.event_id,e.title from events e join resources r on e.event_id=r.event_id where r.resource_url=false;
+----------+-------------------------------+
| event_id | title                         |
+----------+-------------------------------+
|        1 | tech innovators meetup        |
|        2 | ai & ml conference            |
|        3 | frontend development bootcamp |
+----------+-------------------------------+
3 rows in set, 3 warnings (2.969 sec)

mysql> select e.event_id,e.title from events e join resources r on e.event_id=r.event_id where r.resource_url=true;
Empty set, 3 warnings (0.013 sec)

mysql> select e.event_id,e.title from events e join resources r on e.event_id=r.event_id where r.event_id=null;
Empty set (0.011 sec)

mysql> select e.event_id,e.title,count(distinct r.registration_id) as total,avg(f.rating) as avg from events e join registrations r on e.event_id=r.event_id join feedback f on e.event_id=f.event_id where e.status='completed' group by e.event_id,e.title;
+----------+--------------------+-------+--------+
| event_id | title              | total | avg    |
+----------+--------------------+-------+--------+
|        2 | ai & ml conference |     1 | 4.5000 |
+----------+--------------------+-------+--------+
1 row in set (12.442 sec)

mysql> select u.user_id,u.full_name,count(distinct r.user_id) as attended,count(distinct f.feedback_id) as submitted from users u join registrations r on u.user_id=r.user_id join feedback f on u.user_id=f.user_id group by u.user_id,u.full_name;
+---------+-------------+----------+-----------+
| user_id | full_name   | attended | submitted |
+---------+-------------+----------+-----------+
|       2 | bob smith   |        1 |         1 |
|       3 | charlie lee |        1 |         1 |
|       4 | diana king  |        1 |         1 |
+---------+-------------+----------+-----------+
3 rows in set (2.432 sec)

mysql> select u.user_id,u.full_name,count(f.feedback_id) as count from users u join feedback f on u.user_id=f.user_id group by u.user_id,u.full_name order by count desc limit 5;
+---------+-------------+-------+
| user_id | full_name   | count |
+---------+-------------+-------+
|       2 | bob smith   |     1 |
|       3 | charlie lee |     1 |
|       4 | diana king  |     1 |
+---------+-------------+-------+
3 rows in set (1.713 sec)

mysql> r.user_id,r.event_id,count(*) as count from registrations r group by r.user_id,r.event_id having count>1;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'r.user_id,r.event_id,count(*) as count from registrations r group by r.user_id,r' at line 1
mysql> r.user_id,r.event_id,count(*) as count from registrations r group by r.user_id,r.event_id having count(*)>1;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'r.user_id,r.event_id,count(*) as count from registrations r group by r.user_id,r' at line 1
mysql> select r.user_id,r.event_id,count(*) as count from registrations r group by r.user_id,r.event_id having count(*)>1;
Empty set (0.015 sec)

mysql> select date_format(registration_date, '%Y-%m') as month,
    ->        count(registration_id) as registrations
    -> from registrations
    -> where registration_date >= curdate() - interval 12 month
    -> group by month
    -> order by month;
+---------+---------------+
| month   | registrations |
+---------+---------------+
| 2025-06 |             2 |
+---------+---------------+
1 row in set (2.253 sec)

mysql> select e.event_id, e.title,
    ->        avg(timestampdiff(minute, s.start_time, s.end_time)) as avg_duration
    -> from events e
    -> join sessions s on e.event_id = s.event_id
    -> group by e.event_id, e.title;
+----------+-------------------------------+--------------+
| event_id | title                         | avg_duration |
+----------+-------------------------------+--------------+
|        1 | tech innovators meetup        |      60.0000 |
|        2 | ai & ml conference            |      90.0000 |
|        3 | frontend development bootcamp |     120.0000 |
+----------+-------------------------------+--------------+
3 rows in set (1.277 sec)

mysql> select e.event_id, e.title,
    ->        avg(timestampdiff(minute, s.start_time, s.end_time)) as avg_duration
    -> from events e
    -> join sessions s on e.event_id = s.event_id
    -> group by e.event_id, e.title;
+----------+-------------------------------+--------------+
| event_id | title                         | avg_duration |
+----------+-------------------------------+--------------+
|        1 | tech innovators meetup        |      60.0000 |
|        2 | ai & ml conference            |      90.0000 |
|        3 | frontend development bootcamp |     120.0000 |
+----------+-------------------------------+--------------+
3 rows in set (0.016 sec)

mysql> select e.event_id, e.title
    -> from events e
    -> left join sessions s on e.event_id = s.event_id
    -> where s.event_id is null;
Empty set (0.378 sec)