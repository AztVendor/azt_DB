-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 10.12.2.71
-- Generation Time: Apr 21, 2023 at 05:45 PM
-- Server version: 8.0.32-0ubuntu0.20.04.2
-- PHP Version: 7.4.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `AZT`
--

-- --------------------------------------------------------

--
-- Table structure for table `actStatus`
--

CREATE TABLE `actStatus` (
  `act_id` int NOT NULL,
  `sts_code` int NOT NULL,
  `sts_desc` varchar(100) NOT NULL,
  `sts_condition` int NOT NULL
);

--
-- Dumping data for table `actStatus`
--

INSERT INTO `actStatus` (`act_id`, `sts_code`, `sts_desc`, `sts_condition`) VALUES
(1, 0, 'Requested', 1),
(2, 1, 'Accepted', 1),
(3, 2, 'Rejected', 1);

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `AdminId` int NOT NULL,
  `ARoleId` int NOT NULL,
  `Username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Created_At` datetime NOT NULL,
  `Updated_At` datetime NOT NULL
);

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`AdminId`, `ARoleId`, `Username`, `Email`, `Password`, `Token`, `Created_At`, `Updated_At`) VALUES
(1, 0, 'admin@fs.com', 'fs@fs.com', '25d55ad283aa400af464c76d713c07ad', '', '2023-03-15 12:28:20', '2023-03-15 12:28:20');

-- --------------------------------------------------------

--
-- Table structure for table `bizCat`
--

CREATE TABLE `bizCat` (
  `unique_id` int NOT NULL,
  `bizCategory` varchar(1000) NOT NULL,
  `bizCatStatus` int NOT NULL
) ;
--
-- Dumping data for table `bizCat`
--

INSERT INTO `bizCat` (`unique_id`, `bizCategory`, `bizCatStatus`) VALUES
(1001, 'Textiles', 1),
(1002, 'Food', 0),
(1003, 'Electronics', 0),
(1005, 'Fashion Studio', 1);

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `CartId` int NOT NULL,
  `CProductId` int NOT NULL,
  `CUserId` int NOT NULL,
  `CQty` int NOT NULL,
  `CPrice` float NOT NULL,
  `IsOffer` int NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `CStatus` int NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `city`
--

CREATE TABLE `city` (
  `CityId` int NOT NULL,
  `CCountryId` int NOT NULL,
  `CStateId` int NOT NULL,
  `CDistrictId` int NOT NULL,
  `CName` text NOT NULL,
  `CStatus` int NOT NULL
);

--
-- Dumping data for table `city`
--

INSERT INTO `city` (`CityId`, `CCountryId`, `CStateId`, `CDistrictId`, `CName`, `CStatus`) VALUES
(1, 1102, 2001, 1, 'Chennai', 1),
(2, 1103, 2002, 2, 'Ampang', 1);

-- --------------------------------------------------------

--
-- Table structure for table `contactus`
--

CREATE TABLE `contactus` (
  `CId` int NOT NULL,
  `UserId` int NOT NULL,
  `Type` varchar(100) NOT NULL DEFAULT 'Inquery',
  `Title` varchar(255) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `Status` int NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `country`
--

CREATE TABLE `country` (
  `CId` int NOT NULL,
  `CName` varchar(100) NOT NULL,
  `CStatus` int NOT NULL,
  `cRupee` varchar(100) NOT NULL
);

--
-- Dumping data for table `country`
--

INSERT INTO `country` (`CId`, `CName`, `CStatus`, `cRupee`) VALUES
(1101, 'Singapore', 1, 'SGR'),
(1102, 'India', 1, 'INR'),
(1103, 'Malaysia', 1, 'MYR');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `CustId` int NOT NULL,
  `UserId` int NOT NULL,
  `GSTIN` varchar(255) NOT NULL,
  `VatNumber` varchar(100) NOT NULL
);
-- --------------------------------------------------------

--
-- Table structure for table `district`
--

CREATE TABLE `district` (
  `DistrictId` int NOT NULL,
  `DCountryId` int NOT NULL,
  `DStateId` int NOT NULL,
  `DName` text NOT NULL,
  `DStatus` int NOT NULL
);

--
-- Dumping data for table `district`
--

INSERT INTO `district` (`DistrictId`, `DCountryId`, `DStateId`, `DName`, `DStatus`) VALUES
(1, 1102, 2001, 'Chennai', 1),
(2, 1103, 2002, 'Ampang', 1);

-- --------------------------------------------------------

--
-- Table structure for table `driver`
--

CREATE TABLE `driver` (
  `DId` int NOT NULL,
  `PDriverId` int NOT NULL,
  `DTransId` int NOT NULL,
  `DFirstName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DLastName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DMobileNumber` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DPassword` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DAddress` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DImage` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DLicenceNo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DLicenceImage` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CreatedAt` datetime NOT NULL,
  `UpdatedAt` datetime NOT NULL,
  `Reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsAccount` int NOT NULL,
  `IsEdited` int NOT NULL,
  `DStatus` int NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `InventoryId` int NOT NULL,
  `IProductId` int NOT NULL,
  `Stock_Qty` int NOT NULL,
  `Created_At` datetime NOT NULL,
  `Updated_At` datetime NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `macroCat`
--

CREATE TABLE `macroCat` (
  `macUniqueID` int NOT NULL,
  `macDesc` varchar(450) NOT NULL,
  `macBusinessID` int NOT NULL,
  `macMainCatID` int NOT NULL,
  `macSubCatID` int NOT NULL,
  `macImage` varchar(450) NOT NULL,
  `macStatus` int NOT NULL
);

--
-- Dumping data for table `macroCat`
--

INSERT INTO `macroCat` (`macUniqueID`, `macDesc`, `macBusinessID`, `macMainCatID`, `macSubCatID`, `macImage`, `macStatus`) VALUES
(1, 'dfdasf', 23, 1, 1, '', 1),
(2, 'dsffdasf', 23, 1, 1, '', 1),
(3, 'Macro', 23, 3, 3, 'nwMainCatImg6410c39953650.png', 1);

-- --------------------------------------------------------

--
-- Table structure for table `mainCat`
--

CREATE TABLE `mainCat` (
  `mcID` int NOT NULL,
  `mcDesc` varchar(120) NOT NULL,
  `mcBusinessID` int NOT NULL,
  `mcImage` varchar(450) NOT NULL,
  `mcStatus` int NOT NULL
);

--
-- Dumping data for table `mainCat`
--

INSERT INTO `mainCat` (`mcID`, `mcDesc`, `mcBusinessID`, `mcImage`, `mcStatus`) VALUES
(1, 'asdf', 23, '', 1),
(2, 'Men', 25, '', 1),
(3, 'Woman', 23, '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `manufacture`
--

CREATE TABLE `manufacture` (
  `MenuId` int NOT NULL,
  `UserId` int NOT NULL,
  `GSTIN` varchar(255) NOT NULL,
  `VatNumber` varchar(100) NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `models`
--

CREATE TABLE `models` (
  `ModelId` int NOT NULL,
  `Name` text NOT NULL,
  `Status` int NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `navigations`
--

CREATE TABLE `navigations` (
  `NavigationId` int NOT NULL,
  `NavName` varchar(100) NOT NULL,
  `NavOrder` int NOT NULL,
  `ActionPath` varchar(100) NOT NULL,
  `ParentNavId` int DEFAULT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `navigviewright`
--

CREATE TABLE `navigviewright` (
  `NavgViewId` int NOT NULL,
  `Navigations` int NOT NULL,
  `Roles` int DEFAULT NULL,
  `Users` int DEFAULT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `notification`
--

CREATE TABLE `notification` (
  `NId` int NOT NULL,
  `NRoleId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NUserId` int NOT NULL,
  `NTitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NDescription` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NImage` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NStatus` int NOT NULL,
  `CreatedAt` datetime NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `OId` int NOT NULL,
  `OImage` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `OManufactureId` int NOT NULL,
  `OProductId` int NOT NULL,
  `OPrice` int NOT NULL,
  `OUrl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `OStatus` int NOT NULL,
  `CreatedAt` datetime NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `OId` int NOT NULL,
  `JsonDetails` text NOT NULL,
  `OUserId` int NOT NULL,
  `OAddress` varchar(255) NOT NULL,
  `OLandMark` varchar(255) NOT NULL,
  `OCountryId` int NOT NULL,
  `OStateId` int NOT NULL,
  `ODistrictId` int NOT NULL,
  `OCityId` int NOT NULL,
  `IsSameAddress` int NOT NULL,
  `ODeliveryDate` datetime NOT NULL,
  `OTotal` int NOT NULL,
  `OStatus` int NOT NULL,
  `IsCOD` int NOT NULL,
  `TransactionId` varchar(255) DEFAULT NULL,
  `Created_At` datetime NOT NULL,
  `Updated_At` datetime NOT NULL,
  `stIncNumber` varchar(22) NOT NULL,
  `gst` int NOT NULL,
  `ext_km` varchar(7) NOT NULL,
  `costPerkm` varchar(3) NOT NULL,
  `tUserId` int NOT NULL,
  `isMTrans` int NOT NULL,
  `trnsCrg` varchar(8) NOT NULL,
  `ldUndCrg` varchar(8) NOT NULL,
  `extKMCrg` varchar(8) NOT NULL,
  `paymentMode` varchar(40) NOT NULL,
  `paiedAmt` varchar(10) NOT NULL,
  `trans_status` int NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `orders_detail`
--

CREATE TABLE `orders_detail` (
  `OdId` int NOT NULL,
  `POdId` int NOT NULL,
  `CustomId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `OdManuId` int NOT NULL,
  `POdManuId` int NOT NULL,
  `OdTransId` int NOT NULL DEFAULT '0',
  `OdVehicleId` int NOT NULL,
  `OdDriverId` int NOT NULL,
  `OdProductId` int NOT NULL,
  `OdQty` int NOT NULL,
  `OdPrice` float NOT NULL,
  `OdOrderId` int NOT NULL,
  `OdStatus` int NOT NULL,
  `IsOffer` int NOT NULL,
  `IsReview` int NOT NULL,
  `IsSplit` int NOT NULL,
  `IsTransporterSplit` int NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `DeliveryDate` datetime NOT NULL,
  `AcceptedAt` datetime NOT NULL,
  `AssignedAt` datetime NOT NULL,
  `ProcessedAt` datetime NOT NULL,
  `CompletedAt` datetime NOT NULL,
  `TransistAt` datetime NOT NULL,
  `RejectedAt` datetime NOT NULL,
  `cnc_createAT` datetime NOT NULL,
  `cnc_acptAt` datetime NOT NULL,
  `cnc_by` int NOT NULL,
  `penalty` int NOT NULL,
  `vrCode` int NOT NULL,
  `odGst` int NOT NULL,
  `cOrgPrize` float NOT NULL,
  `odHSN` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stlmAmt` float NOT NULL,
  `ordManuPrice` float NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `orders_locations`
--

CREATE TABLE `orders_locations` (
  `LocationId` int NOT NULL,
  `LOrderDetailId` int NOT NULL,
  `Latitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Longitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CreatedAt` datetime NOT NULL,
  `UpdatedAt` datetime NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `ProductId` int NOT NULL,
  `PProductId` int NOT NULL,
  `PCategory` varchar(100) NOT NULL,
  `PManuId` int NOT NULL,
  `PName` text NOT NULL,
  `PImage` text NOT NULL,
  `PMinDeliveryDays` int NOT NULL,
  `PPrice` double NOT NULL,
  `OPrice` varchar(255) NOT NULL,
  `PStock` int NOT NULL,
  `PDescription` text NOT NULL,
  `PAdditionalInfo` text NOT NULL,
  `PTotalReview` int NOT NULL,
  `PReviewAvg` double NOT NULL,
  `IsAccount` int NOT NULL,
  `IsEdited` int NOT NULL,
  `Reason` varchar(255) NOT NULL,
  `PStatus` int NOT NULL,
  `Created_At` datetime NOT NULL,
  `Updated_At` datetime NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `pump`
--

CREATE TABLE `pump` (
  `PumpId` int NOT NULL,
  `Name` text NOT NULL,
  `Status` text NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `ReviewId` int NOT NULL,
  `ROdId` int NOT NULL,
  `RProductId` int NOT NULL,
  `RUserId` int NOT NULL,
  `RTransporterId` int NOT NULL,
  `RManufactureId` int NOT NULL,
  `TranReview` double NOT NULL,
  `TranDescription` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ManuReview` double NOT NULL,
  `ManuDescription` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `RoleId` int NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Notification_Action` int NOT NULL,
  `NavigationId` int NOT NULL,
  `IsRead` tinyint(1) NOT NULL,
  `IsInsert` tinyint(1) NOT NULL,
  `IsUpdate` tinyint(1) NOT NULL,
  `IsDelete` tinyint(1) NOT NULL,
  `Dashboard_View` int NOT NULL,
  `Customer_View` int NOT NULL,
  `Customer_Create` int NOT NULL,
  `Customer_Update` int NOT NULL,
  `Customer_Delete` int NOT NULL,
  `Customer_Action` int NOT NULL,
  `Manufacture_View` int NOT NULL,
  `Manufacture_Create` int NOT NULL,
  `Manufacture_Update` int NOT NULL,
  `Manufacture_Delete` int NOT NULL,
  `Manufacture_Action` int NOT NULL,
  `Transporter_View` int NOT NULL,
  `Transporter_Create` int NOT NULL,
  `Transporter_Update` int NOT NULL,
  `Transporter_Delete` int NOT NULL,
  `Transporter_Action` int NOT NULL,
  `Vehicle_View` int NOT NULL,
  `Vehicle_Create` int NOT NULL,
  `Vehicle_Update` int NOT NULL,
  `Vehicle_Delete` int NOT NULL,
  `Vehicle_Action` int NOT NULL,
  `Driver_View` int NOT NULL,
  `Driver_Create` int NOT NULL,
  `Driver_Update` int NOT NULL,
  `Driver_Delete` int NOT NULL,
  `Driver_Action` int NOT NULL,
  `Request_Manufacture_VIew` int NOT NULL,
  `Request_Manufacture_Action` int NOT NULL,
  `Request_Transporter_View` int NOT NULL,
  `Request_Transporter_Action` int NOT NULL,
  `Request_Vehicle_View` int NOT NULL,
  `Request_Vehicle_Action` int NOT NULL,
  `Request_Driver_View` int NOT NULL,
  `Request_Driver_Action` int NOT NULL,
  `Request_Product_View` int NOT NULL,
  `Request_Product_Action` int NOT NULL,
  `Product_View` int NOT NULL,
  `Product_Create` int NOT NULL,
  `Product_Update` int NOT NULL,
  `Product_Delete` int NOT NULL,
  `Product_Action` int NOT NULL,
  `Order_View` int NOT NULL,
  `Order_Create` int NOT NULL,
  `Order_Update` int NOT NULL,
  `Order_Delete` int NOT NULL,
  `Order_Action` int NOT NULL,
  `Country_View` int NOT NULL,
  `Country_Create` int NOT NULL,
  `Country_Update` int NOT NULL,
  `Country_Delete` int NOT NULL,
  `Country_Action` int NOT NULL,
  `State_View` int NOT NULL,
  `State_Create` int NOT NULL,
  `State_Update` int NOT NULL,
  `State_Delete` int NOT NULL,
  `State_Action` int NOT NULL,
  `District_View` int NOT NULL,
  `District_Create` int NOT NULL,
  `District_Update` int NOT NULL,
  `District_Delete` int NOT NULL,
  `District_Action` int NOT NULL,
  `City_View` int NOT NULL,
  `City_Create` int NOT NULL,
  `City_Update` int NOT NULL,
  `City_Delete` int NOT NULL,
  `City_Action` int NOT NULL,
  `Offers_View` int NOT NULL,
  `Offers_Create` int NOT NULL,
  `Offers_Update` int NOT NULL,
  `Offers_Delete` int NOT NULL,
  `Offers_Action` int NOT NULL,
  `Notification_View` int NOT NULL,
  `Notification_Create` int NOT NULL,
  `Notification_Update` int NOT NULL,
  `Notification_Delete` int NOT NULL,
  `UserAdmin_View` int NOT NULL,
  `UserAdmin_Create` int NOT NULL,
  `UserAdmin_Update` int NOT NULL,
  `UserAdmin_Delete` int NOT NULL,
  `UserAdmin_Action` int NOT NULL,
  `MobileAdmin_View` int NOT NULL,
  `MobileAdmin_Create` int NOT NULL,
  `MobileAdmin_Update` int NOT NULL,
  `MobileAdmin_Delete` int NOT NULL,
  `MobileAdmin_Action` int NOT NULL,
  `Role_View` int NOT NULL,
  `Role_Create` int NOT NULL,
  `Role_Update` int NOT NULL,
  `Role_Delete` int NOT NULL,
  `Report_View` int NOT NULL,
  `Support_View` int NOT NULL,
  `Support_Delete` int NOT NULL
);

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`RoleId`, `Name`, `Notification_Action`, `NavigationId`, `IsRead`, `IsInsert`, `IsUpdate`, `IsDelete`, `Dashboard_View`, `Customer_View`, `Customer_Create`, `Customer_Update`, `Customer_Delete`, `Customer_Action`, `Manufacture_View`, `Manufacture_Create`, `Manufacture_Update`, `Manufacture_Delete`, `Manufacture_Action`, `Transporter_View`, `Transporter_Create`, `Transporter_Update`, `Transporter_Delete`, `Transporter_Action`, `Vehicle_View`, `Vehicle_Create`, `Vehicle_Update`, `Vehicle_Delete`, `Vehicle_Action`, `Driver_View`, `Driver_Create`, `Driver_Update`, `Driver_Delete`, `Driver_Action`, `Request_Manufacture_VIew`, `Request_Manufacture_Action`, `Request_Transporter_View`, `Request_Transporter_Action`, `Request_Vehicle_View`, `Request_Vehicle_Action`, `Request_Driver_View`, `Request_Driver_Action`, `Request_Product_View`, `Request_Product_Action`, `Product_View`, `Product_Create`, `Product_Update`, `Product_Delete`, `Product_Action`, `Order_View`, `Order_Create`, `Order_Update`, `Order_Delete`, `Order_Action`, `Country_View`, `Country_Create`, `Country_Update`, `Country_Delete`, `Country_Action`, `State_View`, `State_Create`, `State_Update`, `State_Delete`, `State_Action`, `District_View`, `District_Create`, `District_Update`, `District_Delete`, `District_Action`, `City_View`, `City_Create`, `City_Update`, `City_Delete`, `City_Action`, `Offers_View`, `Offers_Create`, `Offers_Update`, `Offers_Delete`, `Offers_Action`, `Notification_View`, `Notification_Create`, `Notification_Update`, `Notification_Delete`, `UserAdmin_View`, `UserAdmin_Create`, `UserAdmin_Update`, `UserAdmin_Delete`, `UserAdmin_Action`, `MobileAdmin_View`, `MobileAdmin_Create`, `MobileAdmin_Update`, `MobileAdmin_Delete`, `MobileAdmin_Action`, `Role_View`, `Role_Create`, `Role_Update`, `Role_Delete`, `Report_View`, `Support_View`, `Support_Delete`) VALUES
(1, 'Ultra Admin', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
(2, 'Super Admin', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
(3, 'Manager', 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 'Customer', 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 'Manufacture', 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, 'Transporter', 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 'Vehicle', 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 'Driver', 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `specialCat`
--

CREATE TABLE `specialCat` (
  `spcUniqueID` int NOT NULL,
  `spcDesc` varchar(100) NOT NULL,
  `spcBusinessID` int NOT NULL,
  `spcStatus` int NOT NULL
);

--
-- Dumping data for table `specialCat`
--

INSERT INTO `specialCat` (`spcUniqueID`, `spcDesc`, `spcBusinessID`, `spcStatus`) VALUES
(1, 'sp1', 23, 0);

-- --------------------------------------------------------

--
-- Table structure for table `state`
--

CREATE TABLE `state` (
  `StateId` int NOT NULL,
  `SCountryId` int NOT NULL,
  `SName` varchar(100) NOT NULL,
  `SStatus` int NOT NULL
) ;

--
-- Dumping data for table `state`
--

INSERT INTO `state` (`StateId`, `SCountryId`, `SName`, `SStatus`) VALUES
(2001, 1102, 'Tamil Nadu', 1),
(2002, 1103, 'Kualalumpur', 1),
(2003, 1101, 'Bukit', 1);

-- --------------------------------------------------------

--
-- Table structure for table `subCat`
--

CREATE TABLE `subCat` (
  `subUniqueID` int NOT NULL,
  `subDesc` varchar(450) NOT NULL,
  `subBusinessID` int NOT NULL,
  `subMainCatID` int NOT NULL,
  `subImage` varchar(450) NOT NULL,
  `subCatStatus` int NOT NULL
);

--
-- Dumping data for table `subCat`
--

INSERT INTO `subCat` (`subUniqueID`, `subDesc`, `subBusinessID`, `subMainCatID`, `subImage`, `subCatStatus`) VALUES
(1, 'update', 23, 1, '', 1),
(2, 'Balaji', 23, 3, '', 1),
(3, 'ABC', 23, 1, '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `transporter`
--

CREATE TABLE `transporter` (
  `TransId` int NOT NULL,
  `UserId` int NOT NULL,
  `GSTIN` varchar(255) NOT NULL,
  `VatNumber` varchar(100) NOT NULL
);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `UserId` int NOT NULL,
  `MobileNumber` varchar(15) NOT NULL,
  `userName` varchar(120) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Image` text NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `IsEmailVerify` int NOT NULL DEFAULT '0',
  `Reason` varchar(255) NOT NULL,
  `IsMobileNumberVerify` int NOT NULL DEFAULT '0',
  `Role` int NOT NULL,
  `accountStatus` tinyint(1) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `attempted_count` int NOT NULL,
  `LockAt` datetime DEFAULT NULL,
  `license` int NOT NULL,
  `updatedAt` datetime NOT NULL,
  `superAdminID` int NOT NULL,
  `bizCategoryID` int NOT NULL,
  `licenseExpDate` date NOT NULL,
  `licenseKey` varchar(100) NOT NULL
);

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`UserId`, `MobileNumber`, `userName`, `Image`, `Email`, `Password`, `IsEmailVerify`, `Reason`, `IsMobileNumberVerify`, `Role`, `accountStatus`, `CreatedAt`, `attempted_count`, `LockAt`, `license`, `updatedAt`, `superAdminID`, `bizCategoryID`, `licenseExpDate`, `licenseKey`) VALUES
(1, 'img_5c4259704e5', 'Super Name', '', 'admin@azt.com', 'e3ff3e43e5a17d4b07c57f8fd1b3caa7', 0, '', 0, 1, 1, '2021-06-14 22:46:00', 0, '2023-04-14 11:35:38', 0, '0000-00-00 00:00:00', 0, 0, '0000-00-00', ''),
(23, '9876543210', 'afs', '', 'backoffice@food.com', 'ea304e4145746c13dc65a0f3337f3a34', 0, '', 0, 2, 1, '2023-03-11 05:12:51', 0, '2023-04-14 11:44:10', 1, '2023-03-11 05:12:51', 23, 1001, '2023-04-15', '2023-04-15_23_1'),
(24, '9876543210', 'Afs', '', 'afs@afs.com', 'd41d8cd98f00b204e9800998ecf8427e', 0, '', 0, 2, 1, '2023-03-14 11:42:23', 0, NULL, 2, '2023-03-14 11:42:23', 24, 1005, '0000-00-00', ''),
(25, '9876543210', 'Afs', '', 'afs@afs.com', 'd41d8cd98f00b204e9800998ecf8427e', 0, '', 0, 2, 1, '2023-03-14 11:45:15', 0, NULL, 2, '2023-03-14 11:45:15', 23, 1005, '0000-00-00', ''),
(26, '9876543210', 'afs', '', 'afs@gmail.com', 'd41d8cd98f00b204e9800998ecf8427e', 0, '', 0, 2, 1, '2023-03-17 11:38:29', 0, NULL, 2, '2023-03-17 11:38:29', 26, 1001, '0000-00-00', ''),
(27, '6549465465', 'asdfasddf', '', 's1@food.com', '25d55ad283aa400af464c76d713c07ad', 0, '', 0, 5, 1, '2023-04-01 11:40:24', 0, '2023-04-09 09:24:34', 0, '2023-04-09 09:24:00', 23, 1001, '0000-00-00', ''),
(28, '9999999999', 'ttt', '', 'tt@g.com', 'e10adc3949ba59abbe56e057f20f883e', 0, '', 0, 6, 1, '2023-04-09 01:48:33', 1, '2023-04-14 11:45:51', 0, '2023-04-09 06:44:51', 23, 1001, '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `user_dtls`
--

CREATE TABLE `user_dtls` (
  `udUniqueID` int NOT NULL,
  `userID` int NOT NULL,
  `udCountryID` int NOT NULL,
  `udStateID` int NOT NULL,
  `udDistrictID` int NOT NULL,
  `udCityID` int NOT NULL,
  `udAddress` varchar(450) NOT NULL,
  `udLanmardk` varchar(450) NOT NULL,
  `udGSTNo` varchar(100) NOT NULL
);

--
-- Dumping data for table `user_dtls`
--

INSERT INTO `user_dtls` (`udUniqueID`, `userID`, `udCountryID`, `udStateID`, `udDistrictID`, `udCityID`, `udAddress`, `udLanmardk`, `udGSTNo`) VALUES
(3, 23, 1102, 2001, 1, 1, 'chennai', 'chennai', 'sadfa545'),
(4, 24, 1103, 2002, 2, 2, 'Malaysia', 'Malaysia', 'daf556452154'),
(5, 25, 1103, 2002, 2, 2, 'Malaysia', 'Malaysia', 'dsa55645145564'),
(6, 26, 1102, 2001, 1, 1, 'chennaibbb', 'chennai aaa', 'sadfa545'),
(7, 27, 1102, 2001, 1, 1, 'saflkj', 'jssafjja', 'dsf'),
(8, 28, 1102, 2001, 1, 1, 'dsfs', 'sfsdf', 'asdfasddfsdffsa');

-- --------------------------------------------------------

--
-- Table structure for table `user_permissions`
--

CREATE TABLE `user_permissions` (
  `PId` int NOT NULL,
  `RoleId` int NOT NULL,
  `Dashboard_View` int NOT NULL,
  `Customer_View` int NOT NULL,
  `Customer_Create` int NOT NULL,
  `Customer_Update` int NOT NULL,
  `Customer_Delete` int NOT NULL,
  `Customer_Action` int NOT NULL,
  `Manufacture_View` int NOT NULL,
  `Manufacture_Create` int NOT NULL,
  `Manufacture_Update` int NOT NULL,
  `Manufacture_Delete` int NOT NULL,
  `Manufacture_Action` int NOT NULL,
  `Transporter_View` int NOT NULL,
  `Transporter_Create` int NOT NULL,
  `Transporter_Update` int NOT NULL,
  `Transporter_Delete` int NOT NULL,
  `Transporter_Action` int NOT NULL,
  `Vehicle_View` int NOT NULL,
  `Vehicle_Create` int NOT NULL,
  `Vehicle_Update` int NOT NULL,
  `Vehicle_Delete` int NOT NULL,
  `Vehicle_Action` int NOT NULL,
  `Driver_View` int NOT NULL,
  `Driver_Create` int NOT NULL,
  `Driver_Update` int NOT NULL,
  `Driver_Delete` int NOT NULL,
  `Driver_Action` int NOT NULL,
  `Request_Manufacture_VIew` int NOT NULL,
  `Request_Manufacture_Action` int NOT NULL,
  `Request_Transporter_View` int NOT NULL,
  `Request_Transporter_Action` int NOT NULL,
  `Request_Vehicle_View` int NOT NULL,
  `Request_Vehicle_Action` int NOT NULL,
  `Request_Driver_View` int NOT NULL,
  `Request_Driver_Action` int NOT NULL,
  `Request_Product_View` int NOT NULL,
  `Request_Product_Action` int NOT NULL,
  `Product_View` int NOT NULL,
  `Product_Create` int NOT NULL,
  `Product_Update` int NOT NULL,
  `Product_Delete` int NOT NULL,
  `Product_Action` int NOT NULL,
  `Order_View` int NOT NULL,
  `Order_Create` int NOT NULL,
  `Order_Update` int NOT NULL,
  `Order_Delete` int NOT NULL,
  `Order_Action` int NOT NULL,
  `Country_View` int NOT NULL,
  `Country_Create` int NOT NULL,
  `Country_Update` int NOT NULL,
  `Country_Delete` int NOT NULL,
  `Country_Action` int NOT NULL,
  `State_View` int NOT NULL,
  `State_Create` int NOT NULL,
  `State_Update` int NOT NULL,
  `State_Delete` int NOT NULL,
  `State_Action` int NOT NULL,
  `District_View` int NOT NULL,
  `District_Create` int NOT NULL,
  `District_Update` int NOT NULL,
  `District_Delete` int NOT NULL,
  `District_Action` int NOT NULL,
  `City_View` int NOT NULL,
  `City_Create` int NOT NULL,
  `City_Update` int NOT NULL,
  `City_Delete` int NOT NULL,
  `City_Action` int NOT NULL,
  `Offers_View` int NOT NULL,
  `Offers_Create` int NOT NULL,
  `Offers_Update` int NOT NULL,
  `Offers_Delete` int NOT NULL,
  `Offers_Action` int NOT NULL,
  `Notification_View` int NOT NULL,
  `Notification_Create` int NOT NULL,
  `Notification_Update` int NOT NULL,
  `Notification_Delete` int NOT NULL,
  `Notification_Action` int NOT NULL,
  `CreatedAt` datetime NOT NULL,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ;

--
-- Dumping data for table `user_permissions`
--

INSERT INTO `user_permissions` (`PId`, `RoleId`, `Dashboard_View`, `Customer_View`, `Customer_Create`, `Customer_Update`, `Customer_Delete`, `Customer_Action`, `Manufacture_View`, `Manufacture_Create`, `Manufacture_Update`, `Manufacture_Delete`, `Manufacture_Action`, `Transporter_View`, `Transporter_Create`, `Transporter_Update`, `Transporter_Delete`, `Transporter_Action`, `Vehicle_View`, `Vehicle_Create`, `Vehicle_Update`, `Vehicle_Delete`, `Vehicle_Action`, `Driver_View`, `Driver_Create`, `Driver_Update`, `Driver_Delete`, `Driver_Action`, `Request_Manufacture_VIew`, `Request_Manufacture_Action`, `Request_Transporter_View`, `Request_Transporter_Action`, `Request_Vehicle_View`, `Request_Vehicle_Action`, `Request_Driver_View`, `Request_Driver_Action`, `Request_Product_View`, `Request_Product_Action`, `Product_View`, `Product_Create`, `Product_Update`, `Product_Delete`, `Product_Action`, `Order_View`, `Order_Create`, `Order_Update`, `Order_Delete`, `Order_Action`, `Country_View`, `Country_Create`, `Country_Update`, `Country_Delete`, `Country_Action`, `State_View`, `State_Create`, `State_Update`, `State_Delete`, `State_Action`, `District_View`, `District_Create`, `District_Update`, `District_Delete`, `District_Action`, `City_View`, `City_Create`, `City_Update`, `City_Delete`, `City_Action`, `Offers_View`, `Offers_Create`, `Offers_Update`, `Offers_Delete`, `Offers_Action`, `Notification_View`, `Notification_Create`, `Notification_Update`, `Notification_Delete`, `Notification_Action`, `CreatedAt`, `UpdatedAt`) VALUES
(1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '0000-00-00 00:00:00', '2020-08-02 21:58:49');

-- --------------------------------------------------------

--
-- Table structure for table `vehicle`
--

CREATE TABLE `vehicle` (
  `VId` int NOT NULL,
  `PVehicleId` int NOT NULL,
  `VTransId` int NOT NULL,
  `VRcNo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `VNo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `VRcImage` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CreatedAt` datetime NOT NULL,
  `UpdatedAt` datetime NOT NULL,
  `Reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsAccount` int NOT NULL,
  `IsEdited` int NOT NULL,
  `VStatus` int NOT NULL
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `actStatus`
--
ALTER TABLE `actStatus`
  ADD PRIMARY KEY (`act_id`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`AdminId`);

--
-- Indexes for table `bizCat`
--
ALTER TABLE `bizCat`
  ADD PRIMARY KEY (`unique_id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`CartId`);

--
-- Indexes for table `city`
--
ALTER TABLE `city`
  ADD PRIMARY KEY (`CityId`);

--
-- Indexes for table `contactus`
--
ALTER TABLE `contactus`
  ADD PRIMARY KEY (`CId`);

--
-- Indexes for table `country`
--
ALTER TABLE `country`
  ADD PRIMARY KEY (`CId`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`CustId`);

--
-- Indexes for table `district`
--
ALTER TABLE `district`
  ADD PRIMARY KEY (`DistrictId`);

--
-- Indexes for table `driver`
--
ALTER TABLE `driver`
  ADD PRIMARY KEY (`DId`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`InventoryId`);

--
-- Indexes for table `macroCat`
--
ALTER TABLE `macroCat`
  ADD PRIMARY KEY (`macUniqueID`);

--
-- Indexes for table `mainCat`
--
ALTER TABLE `mainCat`
  ADD PRIMARY KEY (`mcID`);

--
-- Indexes for table `manufacture`
--
ALTER TABLE `manufacture`
  ADD PRIMARY KEY (`MenuId`);

--
-- Indexes for table `models`
--
ALTER TABLE `models`
  ADD PRIMARY KEY (`ModelId`);

--
-- Indexes for table `navigations`
--
ALTER TABLE `navigations`
  ADD PRIMARY KEY (`NavigationId`);

--
-- Indexes for table `navigviewright`
--
ALTER TABLE `navigviewright`
  ADD PRIMARY KEY (`NavgViewId`);

--
-- Indexes for table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`NId`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`OId`);

--
-- Indexes for table `orders_locations`
--
ALTER TABLE `orders_locations`
  ADD PRIMARY KEY (`LocationId`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`ProductId`);

--
-- Indexes for table `pump`
--
ALTER TABLE `pump`
  ADD PRIMARY KEY (`PumpId`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`ReviewId`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`RoleId`);

--
-- Indexes for table `specialCat`
--
ALTER TABLE `specialCat`
  ADD PRIMARY KEY (`spcUniqueID`);

--
-- Indexes for table `state`
--
ALTER TABLE `state`
  ADD PRIMARY KEY (`StateId`);

--
-- Indexes for table `subCat`
--
ALTER TABLE `subCat`
  ADD PRIMARY KEY (`subUniqueID`);

--
-- Indexes for table `transporter`
--
ALTER TABLE `transporter`
  ADD PRIMARY KEY (`TransId`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`UserId`);

--
-- Indexes for table `user_dtls`
--
ALTER TABLE `user_dtls`
  ADD PRIMARY KEY (`udUniqueID`);

--
-- Indexes for table `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD PRIMARY KEY (`PId`);

--
-- Indexes for table `vehicle`
--
ALTER TABLE `vehicle`
  ADD PRIMARY KEY (`VId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `actStatus`
--
ALTER TABLE `actStatus`
  MODIFY `act_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `AdminId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bizCat`
--
ALTER TABLE `bizCat`
  MODIFY `unique_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1006;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `CartId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `city`
--
ALTER TABLE `city`
  MODIFY `CityId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `contactus`
--
ALTER TABLE `contactus`
  MODIFY `CId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `country`
--
ALTER TABLE `country`
  MODIFY `CId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1105;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `CustId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `district`
--
ALTER TABLE `district`
  MODIFY `DistrictId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `driver`
--
ALTER TABLE `driver`
  MODIFY `DId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `InventoryId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `macroCat`
--
ALTER TABLE `macroCat`
  MODIFY `macUniqueID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `mainCat`
--
ALTER TABLE `mainCat`
  MODIFY `mcID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `manufacture`
--
ALTER TABLE `manufacture`
  MODIFY `MenuId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `models`
--
ALTER TABLE `models`
  MODIFY `ModelId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `navigations`
--
ALTER TABLE `navigations`
  MODIFY `NavigationId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `navigviewright`
--
ALTER TABLE `navigviewright`
  MODIFY `NavgViewId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification`
--
ALTER TABLE `notification`
  MODIFY `NId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `OId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders_locations`
--
ALTER TABLE `orders_locations`
  MODIFY `LocationId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `ProductId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pump`
--
ALTER TABLE `pump`
  MODIFY `PumpId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `ReviewId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `RoleId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `specialCat`
--
ALTER TABLE `specialCat`
  MODIFY `spcUniqueID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `state`
--
ALTER TABLE `state`
  MODIFY `StateId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2004;

--
-- AUTO_INCREMENT for table `subCat`
--
ALTER TABLE `subCat`
  MODIFY `subUniqueID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `transporter`
--
ALTER TABLE `transporter`
  MODIFY `TransId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `UserId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `user_dtls`
--
ALTER TABLE `user_dtls`
  MODIFY `udUniqueID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_permissions`
--
ALTER TABLE `user_permissions`
  MODIFY `PId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `vehicle`
--
ALTER TABLE `vehicle`
  MODIFY `VId` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
