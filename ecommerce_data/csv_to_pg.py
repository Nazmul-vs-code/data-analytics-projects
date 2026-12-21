import pandas as pd
import os 
from sqlalchemy import create_engine, text

engine = create_engine('postgresql://postgres:admin@localhost:5432/ecommerce_db')

data_folder = 'ecommerce_data/data/data'

for file in os.listdir(data_folder):
    df = pd.read_csv(os.path.join(data_folder, file))  # joins file names with '\' after 'ecommerce_data/data/data'
    
    table_name = file.replace('.csv', '')
    df.to_sql(table_name, if_exists='replace', index=False, con=engine)
    print(f'{table_name} is successfully ingested!')