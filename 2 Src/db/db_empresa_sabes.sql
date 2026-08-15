DROP TABLE IF EXISTS Expenses;
DROP TABLE IF EXISTS ExpenseType;
DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS TypeUsers;

CREATE TABLE TypeUsers (
    id serial NOT NULL,
    name varchar(64) NOT NULL,
    description varchar(512) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE Users(
    id serial NOT NULL,
    email varchar(32)  NOT NULL,
    name varchar(32)  NOT NULL,
    surnames varchar(32) NOT NULL,
    passhash varchar(256) NOT NULL,
    id_type_user int NOT NULL,
    url_photo varchar(128),
    PRIMARY KEY (id),
    FOREIGN KEY (id_type_user) REFERENCES TypeUsers(id),
    UNIQUE (email)
);
CREATE TABLE ExpenseType(
    id serial NOT NULL,
    name varchar(64) NOT NULL,
    description text NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE Expenses(
    id serial NOT NULL,
    name varchar(128) NOT NULL,
    description text NOT NULL,
    amount float NOT NULL,
    amount_iva float NOT NULL,
    id_type int NOT NULL,
    id_user int NOT NULL,
    created_at timestamp default current_timestamp,
    purchase_date date NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (id_type) REFERENCES ExpenseType(id),
    FOREIGN KEY (id_user) REFERENCES Users(id)
);


-- REGISTROS DE TIPOS DE USUARIO
INSERT INTO public.TypeUsers(name, description) VALUES ('Admin', 'Administrador del Sistema');
INSERT INTO public.TypeUsers(name, description) VALUES ('Financiero', 'Encargado del área de financiera');
INSERT INTO public.TypeUsers(name, description) VALUES ('Contable', 'Encargado del área contable');
INSERT INTO public.TypeUsers(name, description) VALUES ('General', 'Usuario general (rol con menos permisos)');

-- REGISTROS DE USUARIOS
INSERT INTO public.Users (email, name, surnames, passhash, id_type_user) VALUES ('arturo@asbajio.mx','Arturo','García','jsahdeud844#T#$%%T$t43r3343#))',1);
INSERT INTO public.Users (email, name, surnames, passhash, id_type_user) VALUES ('chuchita@asbajio.mx','Chuchita','Chuchita','jsahdeud844#T#$%%T$t43r3343#))',4);

-- REGISTRO DE TIPOS DE GASTOS
INSERT INTO public.ExpenseType (name, description) VALUES ('Aún no definido','Para gastos que aún no tienen una categoría en especial');
INSERT INTO public.ExpenseType (name, description) VALUES ('Gastos en General','Gastos en servicios/productos/ect que utilizara la empresa');
INSERT INTO public.ExpenseType (name, description) VALUES ('Compra de mercancias','Compras para proyectos');

-- REGISTRO DE GASTOS
INSERT INTO public.Expenses (name, description, amount, amount_iva, id_type, id_user, purchase_date) VALUES ('GPU RTX 5090', 'Tarjeta de Vídeo NVIDIA',40000,46400,2,2,'2026-04-20');
INSERT INTO public.Expenses (name, description, amount, amount_iva, id_type, id_user, purchase_date) VALUES ('Rsapberry Pi 5 IA', 'Tarjeta Raspberry 5 con Inteligencia Artificial',5000,5800,3,2,'2026-05-17');
INSERT INTO public.Expenses (name, description, amount, amount_iva, id_type, id_user, purchase_date) VALUES ('Paquete de 100 hojas', 'Paquete de 100 hojas blancas tamaño carta',100,116,2,1,'2026-05-30');
