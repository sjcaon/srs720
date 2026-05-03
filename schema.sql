-- Create a table for public profiles (matches auth.users via triggers/manual insertion)
create table profiles (
  id uuid references auth.users on delete cascade not null primary key,
  full_name text,
  avatar_url text,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Create a table for product categories
create table categories (
  id uuid default uuid_generate_v4() primary key,
  name text not null,
  slug text unique not null,
  image_url text,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Create a table for products
create table products (
  id uuid default uuid_generate_v4() primary key,
  title text not null,
  description text,
  price numeric not null check (price >= 0),
  discount_price numeric check (discount_price >= 0),
  stock_quantity integer not null default 0 check (stock_quantity >= 0),
  category_id uuid references categories(id) on delete set null,
  images text[] default array[]::text[],
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Create a table for orders
create table orders (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references profiles(id) on delete cascade not null,
  total_amount numeric not null check (total_amount >= 0),
  status text not null default 'pending', -- e.g., pending, processing, shipped, delivered, cancelled
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Create a table for order items
create table order_items (
  id uuid default uuid_generate_v4() primary key,
  order_id uuid references orders(id) on delete cascade not null,
  product_id uuid references products(id) on delete restrict not null,
  quantity integer not null default 1 check (quantity > 0),
  price numeric not null check (price >= 0), -- store price at time of purchase
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- --- Enable Row Level Security (RLS) ---
alter table profiles enable row level security;
alter table categories enable row level security;
alter table products enable row level security;
alter table orders enable row level security;
alter table order_items enable row level security;

-- --- Basic Policies ---
-- Profiles: Users can view all profiles, but only update their own
create policy "Public profiles are viewable by everyone." on profiles for select using (true);
create policy "Users can insert their own profile." on profiles for insert with check (auth.uid() = id);
create policy "Users can update own profile." on profiles for update using (auth.uid() = id);

-- Categories & Products: Anyone can read
create policy "Categories are viewable by everyone." on categories for select using (true);
create policy "Products are viewable by everyone." on products for select using (true);

-- Orders: Users can only see and create their own orders
create policy "Users can view their own orders." on orders for select using (auth.uid() = user_id);
create policy "Users can create their own orders." on orders for insert with check (auth.uid() = user_id);

-- Order Items: Users can see and create items for their own orders
create policy "Users can view their own order items." on order_items for select using (
  exists (select 1 from orders where orders.id = order_items.order_id and orders.user_id = auth.uid())
);
create policy "Users can create their own order items." on order_items for insert with check (
  exists (select 1 from orders where orders.id = order_items.order_id and orders.user_id = auth.uid())
);
