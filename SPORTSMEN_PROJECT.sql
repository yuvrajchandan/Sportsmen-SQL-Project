
SPORTSMEN SQL PROJECT

1. Create a table named sportsmen with the following columns: 

	(a) player_id (integer, auto-increment, primary key) 
	(b) name (varchar, not null) 
	(c) country (varchar) 
	(d) sport (varchar) 
	(e) age (integer, with a constraint to be between 10 and 60) 
	(f) ranking (integer) 
	(g) medals_won (integer, default 0) 

=============================================================



mysql> CREATE DATABASE SPORTS;
Query OK, 1 row affected (0.01 sec)

mysql> USE SPORTS;
Database changed

mysql> CREATE TABLE SPORTSMEN(
    -> PlayerID INT PRIMARY KEY,
    -> Name VARCHAR(50),
    -> Country VARCHAR(50),
    -> Sports VARCHAR(50),
    -> Age INT,
    -> Ranking INT,
    -> Medals_won INT DEFAULT 0
    -> );
Query OK, 0 rows affected (0.03 sec)

mysql> DESC SPORTSMEN;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| PlayerID   | int         | NO   | PRI | NULL    |       |
| Name       | varchar(50) | YES  |     | NULL    |       |
| Country    | varchar(50) | YES  |     | NULL    |       |
| Sports     | varchar(50) | YES  |     | NULL    |       |
| Age        | int         | YES  |     | NULL    |       |
| Ranking    | int         | YES  |     | NULL    |       |
| Medals_won | int         | YES  |     | 0       |       |
+------------+-------------+------+-----+---------+-------+
7 rows in set (0.01 sec)

=============================================================

2. Insert Data: 
Insert at least 10 records into the Sportsmen table for various players, including their name, country, sport, age, ranking, and medals won. 

mysql> INSERT INTO SPORTSMEN
    -> (PlayerID,Name,Country,Sports,Age,Ranking,Medals_won)
    -> VALUES
    -> (101,"Rohit Sharma","India","Cricket",50,1,4),
    -> (102,"Virat Kholi","India","Cricket",40,2,2),
    -> (103,"Sunil Chetri","India","Football",30,3,5),
    -> (104,"Cristiano Ronaldo","Portugal","Football",60,4,7),
    -> (105,"Manu Bhakar","India","Shooter",22,5,3),
    -> (106,"Mike Tyson","USA","Boxer",60,1,10),
    -> (107,"Dhayn Chand Singh","India","Hockey",74,2,20),
    -> (108,"Chris Gayle","West Indian","Cricket",46,5,10),
    -> (109,"Michael Phelps","America","Swimming",40,1,30),
    -> (110,"Mark William calaway","America","Wrestler",61,2,0)
    -> ;
Query OK, 10 rows affected (0.02 sec)
Records: 10  Duplicates: 0  Warnings: 0

=============================================================

3. Select All Players: 
Write a query to select all columns for all players in the Sportsmen table. 

mysql> SELECT * FROM SPORTSMEN;
+----------+----------------------+-------------+----------+------+---------+------------+
| PlayerID | Name                 | Country     | Sports   | Age  | Ranking | Medals_won |
+----------+----------------------+-------------+----------+------+---------+------------+
|      101 | Rohit Sharma         | India       | Cricket  |   50 |       1 |          4 |
|      102 | Virat Kholi          | India       | Cricket  |   40 |       2 |          2 |
|      103 | Sunil Chetri         | India       | Football |   30 |       3 |          5 |
|      104 | Cristiano Ronaldo    | Portugal    | Football |   60 |       4 |          7 |
|      105 | Manu Bhakar          | India       | Shooter  |   22 |       5 |          3 |
|      106 | Mike Tyson           | USA         | Boxer    |   60 |       1 |         10 |
|      107 | Dhayn Chand Singh    | India       | Hockey   |   74 |       2 |         20 |
|      108 | Chris Gayle          | West Indian | Cricket  |   46 |       5 |         10 |
|      109 | Michael Phelps       | America     | Swimming |   40 |       1 |         30 |
|      110 | Mark William calaway | America     | Wrestler |   61 |       2 |          0 |
+----------+----------------------+-------------+----------+------+---------+------------+
10 rows in set (0.00 sec)

=============================================================

4. Select Specific Columns: 
Write a query to select the name, country, and sport of all players from the Sportsmen table. 

mysql> SELECT Name,Country,Sports FROM SPORTSMEN;
+----------------------+-------------+----------+
| Name                 | Country     | Sports   |
+----------------------+-------------+----------+
| Rohit Sharma         | India       | Cricket  |
| Virat Kholi          | India       | Cricket  |
| Sunil Chetri         | India       | Football |
| Cristiano Ronaldo    | Portugal    | Football |
| Manu Bhakar          | India       | Shooter  |
| Mike Tyson           | USA         | Boxer    |
| Dhayn Chand Singh    | India       | Hockey   |
| Chris Gayle          | West Indian | Cricket  |
| Michael Phelps       | America     | Swimming |
| Mark William calaway | America     | Wrestler |
+----------------------+-------------+----------+
10 rows in set (0.01 sec)

=============================================================

5. Players from India: 
Write a query to select all columns for players who represent India. 

mysql> SELECT * FROM SPORTSMEN WHERE Country = "India";
+----------+-------------------+---------+----------+------+---------+------------+
| PlayerID | Name              | Country | Sports   | Age  | Ranking | Medals_won |
+----------+-------------------+---------+----------+------+---------+------------+
|      101 | Rohit Sharma      | India   | Cricket  |   50 |       1 |          4 |
|      102 | Virat Kholi       | India   | Cricket  |   40 |       2 |          2 |
|      103 | Sunil Chetri      | India   | Football |   30 |       3 |          5 |
|      105 | Manu Bhakar       | India   | Shooter  |   22 |       5 |          3 |
|      107 | Dhayn Chand Singh | India   | Hockey   |   74 |       2 |         20 |
+----------+-------------------+---------+----------+------+---------+------------+
5 rows in set (0.02 sec)

=============================================================

6. Players Under 30 in Cricket: 
Write a query to select names of sportsmen who are under 30 and play Cricket.

mysql> SELECT Name FROM SPORTSMEN WHERE Age < 30 AND Sports = "Cricket";
Empty set (0.00 sec)

=============================================================

7. Players with More Than 5 Medals: 
Write a query to select names and medals won of sportsmen who have won more than 5 medals. 

mysql> SELECT Name,Medals_won FROM SPORTSMEN WHERE Medals_won > 5;
+-------------------+------------+
| Name              | Medals_won |
+-------------------+------------+
| Cristiano Ronaldo |          7 |
| Mike Tyson        |         10 |
| Dhayn Chand Singh |         20 |
| Chris Gayle       |         10 |
| Michael Phelps    |         30 |
+-------------------+------------+
5 rows in set (0.00 sec)

=============================================================

8. Update Ranking: 
Write a query to update the ranking of the player with player_id = 10 to 1.(example)

mysql> UPDATE SPORTSMEN SET Ranking = 10 WHERE PlayerID = 107;
Query OK, 1 row affected (0.10 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM SPORTSMEN;
+----------+----------------------+-------------+----------+------+---------+------------+
| PlayerID | Name                 | Country     | Sports   | Age  | Ranking | Medals_won |
+----------+----------------------+-------------+----------+------+---------+------------+
|      101 | Rohit Sharma         | India       | Cricket  |   50 |       1 |          4 |
|      102 | Virat Kholi          | India       | Cricket  |   40 |       2 |          2 |
|      103 | Sunil Chetri         | India       | Football |   30 |       3 |          5 |
|      104 | Cristiano Ronaldo    | Portugal    | Football |   60 |       4 |          7 |
|      105 | Manu Bhakar          | India       | Shooter  |   22 |       5 |          3 |
|      106 | Mike Tyson           | USA         | Boxer    |   60 |       1 |         10 |
|      107 | Dhayn Chand Singh    | India       | Hockey   |   74 |      10 |         20 |
|      108 | Chris Gayle          | West Indian | Cricket  |   46 |       5 |         10 |
|      109 | Michael Phelps       | America     | Swimming |   40 |       1 |         30 |
|      110 | Mark William calaway | America     | Wrestler |   61 |       2 |          0 |
+----------+----------------------+-------------+----------+------+---------+------------+
10 rows in set (0.00 sec)

=============================================================

9  Delete Players Over 50: 
Write a query to delete players who are older than 50 from the Sportsmen table.

mysql> DELETE FROM SPORTSMEN WHERE Age >= 50;
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM SPORTSMEN;
+----------+----------------+-------------+----------+------+---------+------------+
| PlayerID | Name           | Country     | Sports   | Age  | Ranking | Medals_won |
+----------+----------------+-------------+----------+------+---------+------------+
|      102 | Virat Kholi    | India       | Cricket  |   40 |       2 |          2 |
|      103 | Sunil Chetri   | India       | Football |   30 |       3 |          5 |
|      105 | Manu Bhakar    | India       | Shooter  |   22 |       5 |          3 |
|      108 | Chris Gayle    | West Indian | Cricket  |   46 |       5 |         10 |
|      109 | Michael Phelps | America     | Swimming |   40 |       1 |         30 |
+----------+----------------+-------------+----------+------+---------+------------+
5 rows in set (0.00 sec)

=============================================================

10 Add a New Column for Gender: 
Write a query to add a new column gender (of type varchar) to the Sportsmen table.


mysql> ALTER TABLE sportsmen ADD COLUMN gender VARCHAR(6) UNIQUE;
Query OK, 0 rows affected (0.15 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM SPORTSMEN;
+----------+----------------+-------------+----------+------+---------+------------+--------+
| PlayerID | Name           | Country     | Sports   | Age  | Ranking | Medals_won | gender |
+----------+----------------+-------------+----------+------+---------+------------+--------+
|      102 | Virat Kholi    | India       | Cricket  |   40 |       2 |          2 | NULL   |
|      103 | Sunil Chetri   | India       | Football |   30 |       3 |          5 | NULL   |
|      105 | Manu Bhakar    | India       | Shooter  |   22 |       5 |          3 | NULL   |
|      108 | Chris Gayle    | West Indian | Cricket  |   46 |       5 |         10 | NULL   |
|      109 | Michael Phelps | America     | Swimming |   40 |       1 |         30 | NULL   |
+----------+----------------+-------------+----------+------+---------+------------+--------+
5 rows in set (0.00 sec)

=============================================================















