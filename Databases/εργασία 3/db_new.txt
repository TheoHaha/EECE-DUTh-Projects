CREATE DATABASE lab2122omada4_RADIOSTATION;

USE lab2122omada4_RADIOSTATION;

CREATE TABLE PROGRAM (
	id int(5) not null,
	name varchar(55) not null,
	subject varchar(55) not null,
	duration time not null,
	primary key (id)
);

CREATE TABLE ZONE (
	programID int(5) not null,
	start_time time not null,
	day enum('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday') not null,
	primary key (programID, start_time, day),
	foreign key (programID) references PROGRAM(id)
);

CREATE TABLE PRODUCER (
	id int(6) not null,
	name varchar(55) not null,
	gender enum('male','female','non-binary'),
	birthday date,
	primary key (id)
);

CREATE TABLE PRODUCED_BY (
	programID int(5) not null,
	producerID int(6) not null,
	primary key (programID, producerID),
	foreign key (programID) references PROGRAM(id),
	foreign key (producerID) references PRODUCER(id)
);

CREATE TABLE SPONSOR (
	id int(6) not null,
	name varchar(55) not null,
	phone_number varchar(10) not null,
	product varchar(55) not null,
	primary key (id)
);

CREATE TABLE SPONSORED_BY (
	programID int(5) not null,
	sponsorID int(6) not null,
	primary key (programID, sponsorID),
	foreign key (programID) references PROGRAM(id),
	foreign key (sponsorID) references SPONSOR(id)
);

CREATE TABLE GUEST (
	id int(6) not null,
	name varchar(55) not null,
	gender enum('male','female','non-binary'),
	birthday date,
	feature_programID int(6) not null,
	feature_date date not null,
	feature_topic varchar(55),
	primary key (id),
	foreign key (feature_programID) references PROGRAM(id)
);

CREATE TABLE PLAYLIST (
	id int(5) not null,
	name varchar(55) not null,
	song_count int(3),
	duration time,
	programID int(5) not null,
	creatorID int(6) not null,
	primary key (id),
	foreign key (programID) references PROGRAM(id),
	foreign key (creatorID) references PRODUCER(id)
);

CREATE TABLE SONG (
	id int(6) not null, 
	title varchar(55) not null,
	artist varchar(55) not null,
	album varchar(55), 
	release_year int(4) not null,
	duration time not null,
	primary key (id)
);

CREATE TABLE BELONGS_TO (
	songID int(6) not null,
	playlistID int(5) not null,
	primary key (songID, playlistID),
	foreign key (songID) references SONG(id),
	foreign key (playlistID) references PLAYLIST(id)
);

INSERT INTO PROGRAM
VALUES (82, 'Athlitiki Kiriaki', 'Sports', '02:00:00');

INSERT INTO PROGRAM
VALUES (63, 'I ora tou politi', 'Politics', '01:00:00');

INSERT INTO PROGRAM
VALUES (99, 'koinonia ora miden', 'Politics', '02:00:00');

INSERT INTO PROGRAM
VALUES (200, 'kalimera ellada', 'Proinadiko', '01:30:00');

INSERT INTO ZONE
VALUES (82, '10:00:00', 'Sunday');

INSERT INTO ZONE
VALUES (63, '09:00:00', 'Monday');

INSERT INTO ZONE
VALUES (99, '05:00:00', 'saturday');

INSERT INTO ZONE
VALUES (200, '10:30:00', 'friday');

INSERT INTO PRODUCER
VALUES (1, 'George Gravalos', 'male', '2000-07-12');

INSERT INTO PRODUCER
VALUES (9, 'Giannis Papadopoulos', 'male', '1968-10-23');

INSERT INTO PRODUCER
VALUES (30, 'Ioannis Papapetrou', 'male', '1992-03-24');

INSERT INTO PRODUCER
VALUES (196, 'Tasos Kalopoulos', 'male', '1969-05-02');

INSERT INTO PRODUCED_BY
VALUES (82, 1);

INSERT INTO PRODUCED_BY
VALUES (82, 9);

INSERT INTO PRODUCED_BY
VALUES (63, 9);

INSERT INTO PRODUCED_BY
VALUES (99, 30);

INSERT INTO PRODUCED_BY
VALUES (200, 55);

INSERT INTO SPONSOR
VALUES (33, 'Adidas GR', '2310555555', 'sportswear');

INSERT INTO SPONSOR
VALUES (44, 'H Gefsi', '2351091919', 'restaurant');

INSERT INTO SPONSOR
VALUES (46, 'Nike GR', '2310425612', 'sport equipment');

INSERT INTO SPONSOR
VALUES (182, 'Amita', '2510323232', 'soft drinks');

INSERT INTO SPONSORED_BY
VALUES (82, 33);

INSERT INTO SPONSORED_BY
VALUES (82, 46);

INSERT INTO SPONSORED_BY
VALUES (200, 182);

INSERT INTO GUEST
VALUES (3, 'Adonis Georgiadis', 'male', '1972-11-06', 63, '2021-02-06', 'Debate');

INSERT INTO GUEST
VALUES (4, 'Kostis Raptopoulos', 'male', '1968-02-17', 82, '2021-06-20', 'Commentary');

INSERT INTO GUEST
VALUES (19, 'Alexis Tsipras', 'male', '1980-08-12', 99, '2025-11-11', 'entertainment');

INSERT INTO GUEST
VALUES (55, 'Grigoris Papadakis', 'male', '1955-01-09', 200, '2020-06-12', 'news');

INSERT INTO PLAYLIST
VALUES (33, 'Laika', 50, '03:00:00', 82, 9);

INSERT INTO PLAYLIST
VALUES (46, 'Pop', 100, '04:00:00', 99, 30);

INSERT INTO PLAYLIST
VALUES (12, 'Rock', 400, '12:00:00', 200, 1);

INSERT INTO SONG
VALUES (1, 'Se Vathmologo', 'Tasos Bougas', null, 1996, '00:03:26');

INSERT INTO SONG
VALUES (29, 'Kai se thelo', 'Sakis Rouvas', null, 2009, '00:03:10');

INSERT INTO SONG
VALUES (87, 'Eimai astatos', 'Pasxalis Terzis', null, 1996, '00:03:58');

INSERT INTO SONG
VALUES (40, 'Rebel Yell', 'Billy Idol', 'Rebel Yell', 1983, '00:04:46');

INSERT INTO SONG
VALUES (41, 'Sweet Child O'' Mine', 'Guns N'' Roses', 'Appetite For Destruction', 1987, '00:05:54');

INSERT INTO BELONGS_TO
VALUES (1, 33);

INSERT INTO BELONGS_TO
VALUES (29, 46);

INSERT INTO BELONGS_TO
VALUES (87, 33);

INSERT INTO BELONGS_TO
VALUES (40, 12);

INSERT INTO BELONGS_TO
VALUES (41, 12);