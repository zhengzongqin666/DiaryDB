
--用户表 
create table users(
    user_id int identity(1,1) primary key not null,
    username nvarchar(50) not null unique,
    password varchar(50) not null,
    create_time datetime default getdate()
);


--  心情表 
create table mood_type(
    mood_id int identity(1,1) primary key,
    mood_icon nvarchar(100) not null,
    mood_name nvarchar(30) null
);


--  天气表 
create table weather(
    weather_id int identity(1,1) primary key,
    weather_name nvarchar(20) not null unique,
    weather_icon nvarchar(100) null
);


-- 日记主表
create table mood_diary(
    diary_id int identity(1,1) primary key,
    user_id int not null,
    mood_id int not null,
    weather_id int null,
    diary_content ntext null,
    record_date date not null,
    create_time datetime default getdate(),
    foreign key(user_id) references users(user_id),
    foreign key(mood_id) references mood_type(mood_id),
    foreign key(weather_id) references weather(weather_id)
);
