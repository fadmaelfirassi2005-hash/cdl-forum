CREATE DATABASE IF NOT EXISTS cdl_forum;
USE cdl_forum;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  password VARCHAR(100) NOT NULL,
  image VARCHAR(300)
);

CREATE TABLE IF NOT EXISTS modules (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS topics (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(300) NOT NULL,
  content TEXT,
  module_id INT,
  user_id INT,
  date DATETIME DEFAULT CURRENT_TIMESTAMP,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  likes INT DEFAULT 0,
  FOREIGN KEY (module_id) REFERENCES modules(id),
  FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS replies (
  id INT AUTO_INCREMENT PRIMARY KEY,
  message VARCHAR(1000),
  topic_id INT,
  user_id INT,
  date DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (topic_id) REFERENCES topics(id),
  FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS favourites (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  topic_id INT,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (topic_id) REFERENCES topics(id)
);

INSERT INTO modules (name) VALUES ('Java'),('Algorithmics'),('Databases'),('Networks'),('Web Development');

INSERT INTO users (name, email, password, image) VALUES
('Ahmed Benali','ahmed.benali@cdl.ma','1234','https://randomuser.me/api/portraits/men/32.jpg'),
('Fatima Zahra','fatima.zahra@cdl.ma','1234','https://randomuser.me/api/portraits/women/44.jpg'),
('Youssef Alami','youssef.alami@cdl.ma','1234','https://randomuser.me/api/portraits/men/56.jpg'),
('Meryem Idrissi','meryem.idrissi@cdl.ma','1234','https://randomuser.me/api/portraits/women/68.jpg'),
('Karim Tazi','karim.tazi@cdl.ma','1234','https://randomuser.me/api/portraits/men/77.jpg');

INSERT INTO topics (title, module_id, user_id, created_at) VALUES
('How does OOP work in Java ?',1,1,NOW()),('Difference between ArrayList and LinkedList ?',1,2,NOW()),('How to use exceptions in Java ?',1,3,NOW()),
('What is the complexity of QuickSort ?',2,2,NOW()),('How to implement a stack in Java ?',2,4,NOW()),('Difference between BFS and DFS ?',2,1,NOW()),
('How to optimize a SQL query ?',3,3,NOW()),('Difference between JOIN and LEFT JOIN ?',3,5,NOW()),('What is a foreign key ?',3,2,NOW()),
('Difference between TCP and UDP ?',4,4,NOW()),('How does the HTTP protocol work ?',4,1,NOW()),('What is a private IP address ?',4,3,NOW()),
('Difference between HTML and HTML5 ?',5,1,NOW()),('How to center a div in CSS ?',5,3,NOW()),('What is the DOM in JavaScript ?',5,2,NOW()),
('Difference between GET and POST in HTTP ?',5,5,NOW()),('How does responsive design work ?',5,4,NOW());

INSERT INTO replies (message, topic_id, user_id) VALUES
('OOP is based on 4 principles: encapsulation, inheritance, polymorphism, abstraction.',1,2),
('In Java, everything is an object except primitive types like int, char, boolean.',1,3),
('ArrayList uses a dynamic array, LinkedList uses chained nodes.',2,4),
('ArrayList is faster for reading, LinkedList is faster for insertion.',2,5),
('Use try-catch blocks to handle exceptions and finally for cleanup code.',3,1),
('There are checked exceptions (IOException) and unchecked exceptions (NullPointerException).',3,4),
('The average complexity of QuickSort is O(n log n), but O(n2) in the worst case.',4,1),
('MergeSort is more stable but uses more memory than QuickSort.',4,3),
('A stack follows LIFO principle: Last In First Out.',5,3),
('In Java you can use the Stack class or implement it with an array.',5,2),
('BFS explores level by level using a queue, DFS goes deep using a stack.',6,5),
('BFS is better for finding shortest paths, DFS for exploring all possibilities.',6,4),
('Use INDEX on columns used in WHERE and JOIN clauses.',7,1),
('Avoid SELECT *, always specify only the columns you need.',7,5),
('JOIN returns only rows that have a match in both tables.',8,2),
('LEFT JOIN returns all rows from the left table even without a match.',8,4),
('A foreign key is a column that references the primary key of another table.',9,1),
('Foreign keys ensure referential integrity between related tables.',9,3),
('TCP guarantees data delivery with acknowledgment, UDP does not.',10,2),
('UDP is faster, used for video streaming and online games.',10,3),
('HTTP is a stateless protocol used to transfer data between client and server.',11,4),
('HTTPS is the secure version of HTTP using SSL/TLS encryption.',11,5),
('Private IP addresses are used inside local networks, not routable on the internet.',12,1),
('Common private ranges: 192.168.x.x, 10.x.x.x, 172.16.x.x',12,2),
('HTML5 adds semantic tags like header, footer, article, section.',13,2),
('HTML5 natively supports audio, video and canvas without plugins.',13,4),
('The modern way: display flex with justify-content and align-items center.',14,3),
('You can also use CSS Grid or position absolute with transform translate.',14,1),
('The DOM is a tree representation of the HTML page manipulable with JavaScript.',15,5),
('Use document.getElementById or querySelector to access DOM elements.',15,1),
('GET sends data in the URL, POST sends it in the request body.',16,2),
('POST is more secure for sensitive data like passwords and forms.',16,3),
('Responsive design uses CSS media queries to adapt the layout to screen size.',17,3),
('Mobile-first means designing for small screens first then scaling up.',17,4);

INSERT INTO favourites (user_id, topic_id) VALUES
(1,4),(1,8),(1,15),(2,1),(2,10),(2,13),(3,2),(3,6),(3,16),(4,3),(4,7),(4,17),(5,5),(5,9),(5,11);
