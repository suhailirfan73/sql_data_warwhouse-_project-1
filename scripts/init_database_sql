  /*
  create database and schemas 
  
  script purpose :
  this script creates a new database named 'Datawarehouse' after checking if it already exists.If database exists,it is dropped and 
  recreated.Additionally ,the script sets up three schemas with in database :'bronze','silver','gold'
    
  warining:
  running this script will drop the entrie 'Datawarehouse' database if it exists.
  all the data will delete permentaly deleted.proceed with caution and ensure you have proper backup before running this script.  
  */
  
  use master;
  go
  
  --drop and recreate the datawarehouse database 
  if exists(select 1 from sys.database where name='Datawarehouse')
  begin 
  alter database Datawarehouse set single_user with roll_back immediate;
  drop database datawarehouse;
  end;
  go
  
  -- Create database 'Datawarehouse'
  create database Datawarehouse
  
  use Datawarehouse
  
  create schema bronze;
  
  create schema silver;
  
  create schema gold;
  
