create table if not exists customers(
id bigint generated always as identity primary key,
full_name text not null check(length(trim(full_name)) > 0),
email varchar(150) unique not null check(length(trim(email)) > 0),
birth_date date,
city varchar(250),
state varchar(2) check(length(trim(state)) = 2),
is_active boolean not null default true,
created_at TIMESTAMPTZ not null default current_timestamp
);