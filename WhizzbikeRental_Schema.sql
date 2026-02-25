-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema 
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema WhizzbikeRental_portfolio_db
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema WhizzbikeRental_portfolio_db
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `WhizzbikeRental_portfolio_db` ;
USE `WhizzbikeRental_portfolio_db` ;

-- -----------------------------------------------------
-- Table `WhizzbikeRental_portfolio_db`.`CUSTOMERS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `WhizzbikeRental_portfolio_db`.`CUSTOMERS` (
  `CustomerID` INT NOT NULL AUTO_INCREMENT,
  `FirstName` VARCHAR(45) NOT NULL,
  `LastName` VARCHAR(45) NOT NULL,
  `Email` VARCHAR(45) NOT NULL,
  `Phone` VARCHAR(20) NOT NULL,
  `DOB` DATE NOT NULL,
  `PreferredLanguage` VARCHAR(45) NOT NULL,
  `Address` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`CustomerID`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `WhizzbikeRental_portfolio_db`.`PLANS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `WhizzbikeRental_portfolio_db`.`PLANS` (
  `PlanID` INT NOT NULL AUTO_INCREMENT,
  `PlanName` VARCHAR(45) NOT NULL,
  `MonthlyPrice` DECIMAL(10,2) NOT NULL,
  `Description` VARCHAR(45) NULL,
  PRIMARY KEY (`PlanID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `WhizzbikeRental_portfolio_db`.`LOCATIONS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `WhizzbikeRental_portfolio_db`.`LOCATIONS` (
  `LocationID` INT NOT NULL AUTO_INCREMENT,
  `LocationName` VARCHAR(45) NOT NULL,
  `Address` VARCHAR(45) NOT NULL,
  `City` VARCHAR(45) NOT NULL,
  `State` VARCHAR(45) NOT NULL,
  `Capacity` INT NOT NULL,
  PRIMARY KEY (`LocationID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `WhizzbikeRental_portfolio_db`.`E_BIKES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `WhizzbikeRental_portfolio_db`.`E_BIKES` (
  `BikeID` INT NOT NULL AUTO_INCREMENT,
  `ModelName` VARCHAR(45) NOT NULL,
  `MaxSpeedMPH` INT NOT NULL,
  `BatteryCapacity` INT NOT NULL,
  `RangePerCharge` INT NOT NULL,
  `GPSTrackerID` VARCHAR(45) NOT NULL,
  `CurrentStatus` ENUM('Available', 'Rented', 'Under Maintenance') NOT NULL DEFAULT 'Available',
  `LocationID` INT NOT NULL,
  PRIMARY KEY (`BikeID`),
  UNIQUE INDEX `GPSTrackerID_UNIQUE` (`GPSTrackerID` ASC) VISIBLE,
  INDEX `fk_E_BIKES_LOCATIONS_idx` (`LocationID` ASC) VISIBLE,
  CONSTRAINT `fk_E_BIKES_LOCATIONS`
    FOREIGN KEY (`LocationID`)
    REFERENCES `WhizzbikeRental_portfolio_db`.`LOCATIONS` (`LocationID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `WhizzbikeRental_portfolio_db`.`SUBSCRIPTIONS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `WhizzbikeRental_portfolio_db`.`SUBSCRIPTIONS` (
  `SubscriptionID` INT NOT NULL AUTO_INCREMENT,
  `StartDate` DATE NOT NULL,
  `EndDate` DATE NULL,
  `SubscriptionStatus` ENUM('Active', 'Cancelled', 'Completed') NOT NULL DEFAULT 'Active',
  `CustomerID` INT NOT NULL,
  `PlanID` INT NOT NULL,
  `BikeID` INT NOT NULL,
  `PickupLocationID` INT NOT NULL,
  PRIMARY KEY (`SubscriptionID`),
  INDEX `fk_SUBSCRIPTIONS_CUSTOMERS1_idx` (`CustomerID` ASC) VISIBLE,
  INDEX `fk_SUBSCRIPTIONS_PLANS1_idx` (`PlanID` ASC) VISIBLE,
  INDEX `fk_SUBSCRIPTIONS_E_BIKES1_idx` (`BikeID` ASC) VISIBLE,
  INDEX `fk_SUBSCRIPTIONS_LOCATIONS1_idx` (`PickupLocationID` ASC) VISIBLE,
  CONSTRAINT `fk_SUBSCRIPTIONS_CUSTOMERS1`
    FOREIGN KEY (`CustomerID`)
    REFERENCES `WhizzbikeRental_portfolio_db`.`CUSTOMERS` (`CustomerID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_SUBSCRIPTIONS_PLANS1`
    FOREIGN KEY (`PlanID`)
    REFERENCES `WhizzbikeRental_portfolio_db`.`PLANS` (`PlanID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_SUBSCRIPTIONS_E_BIKES1`
    FOREIGN KEY (`BikeID`)
    REFERENCES `WhizzbikeRental_portfolio_db`.`E_BIKES` (`BikeID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_SUBSCRIPTIONS_LOCATIONS1`
    FOREIGN KEY (`PickupLocationID`)
    REFERENCES `WhizzbikeRental_portfolio_db`.`LOCATIONS` (`LocationID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `WhizzbikeRental_portfolio_db`.`MAINTENANCES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `WhizzbikeRental_portfolio_db`.`MAINTENANCES` (
  `MaintenanceID` INT NOT NULL AUTO_INCREMENT,
  `MaintenanceType` ENUM('Repair', 'Routine Check') NOT NULL DEFAULT 'Routine Check',
  `MaintenanceDate` DATE NOT NULL,
  `CompletionDate` DATE NULL,
  `Status` ENUM('Scheduled', 'In Progress', 'Completed') NOT NULL DEFAULT 'Scheduled',
  `BikeID` INT NOT NULL,
  PRIMARY KEY (`MaintenanceID`),
  INDEX `fk_MAINTENANCES_E_BIKES1_idx` (`BikeID` ASC) VISIBLE,
  CONSTRAINT `fk_MAINTENANCES_E_BIKES1`
    FOREIGN KEY (`BikeID`)
    REFERENCES `WhizzbikeRental_portfolio_db`.`E_BIKES` (`BikeID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
