create schema pizzaria; 

create table cliente (
id_cliente int primary key auto_increment,
nome varchar(100) not null,
telefone varchar(20) not null,
email varchar(100) not null,
cidade varchar (80)not null);

create table endereco (
id_endereco int primary key auto_increment,
id_cliente int not null,
rua varchar(150) not null,
numero varchar(10) not null,
bairro varchar(80) not null,

foreign key (id_cliente) references cliente (id_cliente));

create table categoria (
id_categoria int primary key auto_increment,
nome varchar(80) not null,
descricao varchar(200)not null);

create table pizza (
id_pizza int primary key auto_increment,
id_categoria int not null,
nome varchar(100) not null, 
sabor varchar(80) not null,
tamanho varchar(20) not null,
preco decimal(8,2) not null,
foreign key (id_categoria) references categoria (id_categoria));

create table pedido (
id_pedido int primary key auto_increment,
id_cliente int not null,
id_pizza int not null,
data_pedido date not null,
quantidade int not null,
status_pedido varchar(30) not null,
foreign key (id_cliente) references cliente (id_cliente),
foreign key (id_pizza) references pizza (id_pizza));

insert into categoria (nome, descricao) values ("tradicional", "Pizza clássicas do cardápio");
insert into categoria (nome, descricao) values ("Especial", "Pizza premium com ingredientes diferenciados");
insert into categoria (nome, descricao) values ("Doce", "Pizza com recheio doce");

insert into cliente (nome, telefone, email, cidade) values ("Ana Souza", '4991112233', 'ana@email.com','Videira');
insert into cliente (nome, telefone, email, cidade) values ("Bruno Lima", '4994445566', 'bruno@email.com','Caçador');
insert into cliente (nome, telefone, email, cidade) values ("Carla Melo", '4997778899', 'carla@email.com','Fraiburgo');
insert into cliente (nome, telefone, email, cidade) values ("Diego Costa", '4990001122', 'diego@email.com','Videira');

insert into endereco (id_cliente, rua, numero, bairro) values ('1', 'Rua das Flores', '123', 'Centro');
insert into endereco (id_cliente, rua, numero, bairro) values ('2', 'Av Brasil', '456', 'São Cristóvão');
insert into endereco (id_cliente, rua, numero, bairro) values ('3', 'Rua XV de Novembro', '789', 'Centro');
insert into endereco (id_cliente, rua, numero, bairro) values ('4', 'Rua Tiradentes', '321', 'Vila Nova');

insert into pizza (id_categoria, nome, sabor, tamanho, preco) values ('1', 'Margherita','Queijo e Tomate', 'M', '35.90');
insert into pizza (id_categoria, nome, sabor, tamanho, preco) values ('1', 'Portuguesa','Presunto e ovos', 'G','49.90');
insert into pizza (id_categoria, nome, sabor, tamanho, preco) values ('2', 'Margherita','Frango e Barbecue', 'G', '54.90');
insert into pizza (id_categoria, nome, sabor, tamanho, preco) values ('3', 'Chocolate','Nutella e Morango', 'M', '42.00');

INSERT INTO pedido (id_cliente, id_pizza, data_pedido, quantidade, status_pedido) values ('1', '2', '2024-10-01', '1', 'Entregue');
INSERT INTO pedido (id_cliente, id_pizza, data_pedido, quantidade, status_pedido) values ('2', '1', '2024-10-03', '2', 'Entregue');
INSERT INTO pedido (id_cliente, id_pizza, data_pedido, quantidade, status_pedido) values ('3', '3', '2024-10-01', '1', 'Aguardando');
INSERT INTO pedido (id_cliente, id_pizza, data_pedido, quantidade, status_pedido) values ('1', '1', '2024-10-07', '3', 'Em Preparo');
INSERT INTO pedido (id_cliente, id_pizza, data_pedido, quantidade, status_pedido) values ('4', '4', '2024-10-10', '1', 'Aguardando ');

select *from cliente where cidade = 'Videira';

select c.nome as cliente, e. rua, e.numero, e.bairro from endereco e inner join cliente c on c.id_cliente = e.id_cliente;

select count(*) from pedido;

update pedido set status_pedido = 'Entregue' where id_pedido = 3;

alter table pedido add desconto decimal(5.2) Default 0.0 not null;


delimiter $$
create trigger trg_log_pedido
after insert on pedido 
for each row
begin
	insert into log_pedido (id_pedido, data_hora, mensagem)
    values (new.id_pedido, now(), 'Novo pedido registrado');
end $$
delimiter ;
select * from log_pedido;

create view vw_pizzas_cardapio as Select p.nome, p.sabor, p.tamanho, p.preco as pizza, ca.nome as categoria from pizza p inner join categoria ca on p.id_categoria = ca.id_categoria;

select * from vw_pizzas_cardapio where categoria = 'Especial';

