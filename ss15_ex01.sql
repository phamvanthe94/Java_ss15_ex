create table if not exists category
(
    category_id int auto_increment
        primary key,
    name        varchar(100) not null,
    description text         null,
    constraint name
        unique (name)
);

create table if not exists product
(
    product_id  varchar(10)    not null
        primary key,
    name        varchar(100)   not null,
    price       decimal(15, 2) not null,
    stock       int default 0  null,
    category_id int            null,
    constraint name
        unique (name),
    constraint product_ibfk_1
        foreign key (category_id) references category (category_id),
    constraint product_chk_1
        check (`price` > 0)
);

create index category_id
    on product (category_id);

create table if not exists user
(
    user_id    int auto_increment
        primary key,
    name       varchar(100)                        not null,
    email      varchar(100)                        not null,
    password   varchar(100)                        not null,
    created_at timestamp default CURRENT_TIMESTAMP null,
    constraint email
        unique (email)
);

create table if not exists `order`
(
    order_id     int auto_increment
        primary key,
    user_id      int                                 null,
    total_amount decimal(15, 2)                      null,
    created_at   timestamp default CURRENT_TIMESTAMP null,
    constraint order_ibfk_1
        foreign key (user_id) references user (user_id)
);

create index user_id
    on `order` (user_id);

create table if not exists order_detail
(
    order_id      int            not null,
    product_id    varchar(10)    not null,
    quantity      int            not null,
    price_at_time decimal(15, 2) not null,
    constraint `PRIMARY`
        primary key (order_id, product_id),
    constraint order_detail_ibfk_1
        foreign key (order_id) references `order` (order_id),
    constraint order_detail_ibfk_2
        foreign key (product_id) references product (product_id),
    constraint order_detail_chk_1
        check (`quantity` > 0)
);

create index product_id
    on order_detail (product_id);


