CREATE TABLE IF NOT EXISTS properties (
  id SERIAL PRIMARY KEY,
  title_en TEXT NOT NULL,
  title_es TEXT NOT NULL,
  description_en TEXT NOT NULL,
  description_es TEXT NOT NULL,
  price INTEGER NOT NULL,
  status VARCHAR(30) NOT NULL DEFAULT 'for_sale',
  address TEXT NOT NULL,
  city VARCHAR(100) NOT NULL,
  zip_code VARCHAR(20),
  beds INTEGER NOT NULL,
  baths NUMERIC(3,1) NOT NULL,
  sqft INTEGER NOT NULL,
  lot_size VARCHAR(50),
  year_built INTEGER,
  features_en TEXT[] DEFAULT '{}',
  features_es TEXT[] DEFAULT '{}',
  images TEXT[] NOT NULL DEFAULT '{}',
  featured BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS leads (
  id SERIAL PRIMARY KEY,
  type VARCHAR(30) NOT NULL,
  full_name TEXT NOT NULL,
  phone TEXT NOT NULL,
  email TEXT NOT NULL,
  preferred_language VARCHAR(10) DEFAULT 'en',
  property_ref TEXT,
  message TEXT,
  status VARCHAR(20) DEFAULT 'new',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
