-- CSE340 Database Rebuild Script
-- Thomas Osholenoya Etiuzale

-- Create tables if they don't exist
CREATE TABLE IF NOT EXISTS public.account (
    account_id SERIAL PRIMARY KEY,
    account_firstname VARCHAR(50) NOT NULL,
    account_lastname VARCHAR(50) NOT NULL,
    account_email VARCHAR(100) NOT NULL,
    account_password VARCHAR(100) NOT NULL,
    account_type VARCHAR(20) DEFAULT 'Client'
);

CREATE TABLE IF NOT EXISTS public.classification (
    classification_id SERIAL PRIMARY KEY,
    classification_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS public.inventory (
    inv_id SERIAL PRIMARY KEY,
    inv_make VARCHAR(50) NOT NULL,
    inv_model VARCHAR(50) NOT NULL,
    inv_year CHAR(4) NOT NULL,
    inv_description TEXT NOT NULL,
    inv_image VARCHAR(255) DEFAULT '/images/default',
    inv_thumbnail VARCHAR(255) DEFAULT '/images/default',
    inv_price DECIMAL(10,2) NOT NULL,
    inv_miles INTEGER NOT NULL,
    inv_color VARCHAR(50) NOT NULL,
    classification_id INTEGER REFERENCES public.classification(classification_id)
);

-- Insert classification data
INSERT INTO public.classification (classification_name) VALUES 
('Custom'), ('Sport'), ('SUV'), ('Truck'), ('Sedan')
ON CONFLICT DO NOTHING;

-- Insert inventory data
INSERT INTO public.inventory (inv_make, inv_model, inv_year, inv_description, inv_image, inv_thumbnail, inv_price, inv_miles, inv_color, classification_id) VALUES
('Chevy', 'Camaro', '2018', 'If you want to look cool this is the ar you need! This car has great performance at an affordable price. Own it today!', '/images/camaro.jpg', '/images/camaro-tn.jpg', 25000, 101222, 'Silver', 2),
('BMW', 'M3', '2020', 'German engineering at its finest. High performance luxury sedan.', '/images/bmw-m3.jpg', '/images/bmw-m3-tn.jpg', 65000, 15234, 'Black', 2),
('Ford', 'Explorer', '2019', 'Family SUV with plenty of space and modern features.', '/images/explorer.jpg', '/images/explorer-tn.jpg', 32000, 45000, 'White', 3),
('GM', 'Hummer', '2016', 'Do you have 6 kids and like to go offroading? The Hummer gives you the small interiors with an engine to get you out of any muddy or rocky situation.', '/images/hummer.jpg', '/images/hummer-tn.jpg', 58800, 51254, 'Yellow', 3),
('Toyota', 'Camry', '2021', 'Reliable and fuel-efficient sedan perfect for daily commuting.', '/images/camry.jpg', '/images/camry-tn.jpg', 28000, 12000, 'Blue', 5)
ON CONFLICT DO NOTHING;

-- FROM ASSIGNMENT 2 TASK 1:

-- Update GM Hummer description
UPDATE inventory
SET inv_description = REPLACE(inv_description, 'small interiors', 'a huge interior')
WHERE inv_make = 'GM' AND inv_model = 'Hummer';

-- Update image paths to include /vehicles
UPDATE inventory
SET 
    inv_image = REPLACE(inv_image, '/images/', '/images/vehicles/'),
    inv_thumbnail = REPLACE(inv_thumbnail, '/images/', '/images/vehicles/');