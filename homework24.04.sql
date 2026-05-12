CREATE TABLE clients(
	id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
	name varchar(32) NOT NULL,
	phone varchar(20) UNIQUE NOT NULL,
	email varchar(64) UNIQUE NOT NULL
);

CREATE TABLE vodiy(
	id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
	name varchar(32) NOT NULL,
	phone varchar(20) UNIQUE NOT NULL,
	experience int NULL,
	rayting decimal(3,2) NOT NULL

	CONSTRAINT CK_vodiy_rating CHECK (rayting BETWEEN 0 AND 5),
	CONSTRAINT CK_vodiy_experience CHECK (experience >=0)
);

CREATE TABLE car(
	id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
	car_number varchar(16) UNIQUE NOT NULL,
	model varchar(32) NOT NULL,
	color varchar(32) NOT NULL,
	driver_id int UNIQUE NOT NULL,

	CONSTRAINT FK_vodiy_car FOREIGN KEY (driver_id) REFERENCES vodiy(id)
	ON DELETE CASCADE
);

CREATE TABLE trip_status(
	id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
	status_name varchar(32) UNIQUE NOT NULL
);

CREATE TABLE trips(
	id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
	clients_id int NOT NULL,
	vodiy_id int NOT NULL,
	car_id int NOT NULL,
	status_id int NOT NULL,
	price DECIMAL(10, 2) NOT NULL,
	trips_date date NOT NULL,

	CONSTRAINT CK_trips_price CHECK(price > 0),

	CONSTRAINT FK_trips_clients FOREIGN KEY (clients_id) REFERENCES clients(id),
	CONSTRAINT FK_trips_vodiy FOREIGN KEY (vodiy_id) REFERENCES vodiy(id),
	CONSTRAINT FK_trips_car FOREIGN KEY (car_id) REFERENCES car(id),
	CONSTRAINT FK_trips_status FOREIGN KEY (status_id) REFERENCES trip_status(id)
);