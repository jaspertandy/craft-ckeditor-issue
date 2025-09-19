-- MySQL dump 10.13  Distrib 8.0.27, for macos11 (arm64)
--
-- Host: 127.0.0.1    Database: craft
-- ------------------------------------------------------
-- Server version	8.4.4

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `id` int NOT NULL,
  `primaryOwnerId` int DEFAULT NULL,
  `fieldId` int DEFAULT NULL,
  `countryCode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `administrativeArea` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `locality` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dependentLocality` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postalCode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sortingCode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addressLine1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addressLine2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addressLine3` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organization` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organizationTaxId` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fullName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `firstName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lastName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_cyohckgiisyqytdjxjcolmolxrxnfzymcjtr` (`primaryOwnerId`),
  CONSTRAINT `fk_bzikglaaznrtmumqmzttmyahyiwjilbapnfn` FOREIGN KEY (`id`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cyohckgiisyqytdjxjcolmolxrxnfzymcjtr` FOREIGN KEY (`primaryOwnerId`) REFERENCES `elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `announcements`
--

DROP TABLE IF EXISTS `announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `pluginId` int DEFAULT NULL,
  `heading` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `unread` tinyint(1) NOT NULL DEFAULT '1',
  `dateRead` datetime DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_qxbdzuzsskjllxpvjdlqygggpiirnkagzcec` (`userId`,`unread`,`dateRead`,`dateCreated`),
  KEY `idx_zichfybnptudqbkteeotzjfcngcmhkesehyp` (`dateRead`),
  KEY `fk_tcczrejeokfolqameyndnttzfnoczjtwugku` (`pluginId`),
  CONSTRAINT `fk_tcczrejeokfolqameyndnttzfnoczjtwugku` FOREIGN KEY (`pluginId`) REFERENCES `plugins` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_zesackzzxjkrrwznndpmntnmwfbyrwpkkvke` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcements`
--

LOCK TABLES `announcements` WRITE;
/*!40000 ALTER TABLE `announcements` DISABLE KEYS */;
/*!40000 ALTER TABLE `announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assetindexdata`
--

DROP TABLE IF EXISTS `assetindexdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assetindexdata` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sessionId` int NOT NULL,
  `volumeId` int NOT NULL,
  `uri` text COLLATE utf8mb4_unicode_ci,
  `size` bigint unsigned DEFAULT NULL,
  `timestamp` datetime DEFAULT NULL,
  `isDir` tinyint(1) DEFAULT '0',
  `recordId` int DEFAULT NULL,
  `isSkipped` tinyint(1) DEFAULT '0',
  `inProgress` tinyint(1) DEFAULT '0',
  `completed` tinyint(1) DEFAULT '0',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_bcosdqwjhslbzauejrpjtzonzvynowcoivyn` (`sessionId`,`volumeId`),
  KEY `idx_nzfismqbunamxylvzhietlrplhymgsgacpbk` (`volumeId`),
  CONSTRAINT `fk_ibbeqrbmashkypjrezziliqacvglhnwynfqf` FOREIGN KEY (`volumeId`) REFERENCES `volumes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_lfyhwnsiiwzgrteujhbwsxsucchdlqahzzst` FOREIGN KEY (`sessionId`) REFERENCES `assetindexingsessions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assetindexdata`
--

LOCK TABLES `assetindexdata` WRITE;
/*!40000 ALTER TABLE `assetindexdata` DISABLE KEYS */;
/*!40000 ALTER TABLE `assetindexdata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assetindexingsessions`
--

DROP TABLE IF EXISTS `assetindexingsessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assetindexingsessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `indexedVolumes` text COLLATE utf8mb4_unicode_ci,
  `totalEntries` int DEFAULT NULL,
  `processedEntries` int NOT NULL DEFAULT '0',
  `cacheRemoteImages` tinyint(1) DEFAULT NULL,
  `listEmptyFolders` tinyint(1) DEFAULT '0',
  `isCli` tinyint(1) DEFAULT '0',
  `actionRequired` tinyint(1) DEFAULT '0',
  `processIfRootEmpty` tinyint(1) DEFAULT '0',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assetindexingsessions`
--

LOCK TABLES `assetindexingsessions` WRITE;
/*!40000 ALTER TABLE `assetindexingsessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `assetindexingsessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assets`
--

DROP TABLE IF EXISTS `assets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assets` (
  `id` int NOT NULL,
  `volumeId` int DEFAULT NULL,
  `folderId` int NOT NULL,
  `uploaderId` int DEFAULT NULL,
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mimeType` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kind` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unknown',
  `alt` text COLLATE utf8mb4_unicode_ci,
  `width` int unsigned DEFAULT NULL,
  `height` int unsigned DEFAULT NULL,
  `size` bigint unsigned DEFAULT NULL,
  `focalPoint` varchar(13) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deletedWithVolume` tinyint(1) DEFAULT NULL,
  `keptFile` tinyint(1) DEFAULT NULL,
  `dateModified` datetime DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_dwywvdvuoamcfoxbzfezofcdzrwwzhppzjec` (`filename`,`folderId`),
  KEY `idx_jtczuntyqwwtzanlrpvaaealxjkcgtbwnxrd` (`folderId`),
  KEY `idx_xzragimzcczedhdgnfrlryvmsvgptbcbxgmi` (`volumeId`),
  KEY `fk_njpybhshxfpegtptbjclxjwibqpcjbetdrjh` (`uploaderId`),
  CONSTRAINT `fk_kpomvpdcywcljgayinjpxxtflfbqdvkmxvmd` FOREIGN KEY (`volumeId`) REFERENCES `volumes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mqqnmapwzniwqmnopzlbiafygqxsxphaeajo` FOREIGN KEY (`folderId`) REFERENCES `volumefolders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_njpybhshxfpegtptbjclxjwibqpcjbetdrjh` FOREIGN KEY (`uploaderId`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_ybjevdzfpvflilsqlhfeoytsdnhpkfuolzyx` FOREIGN KEY (`id`) REFERENCES `elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assets`
--

LOCK TABLES `assets` WRITE;
/*!40000 ALTER TABLE `assets` DISABLE KEYS */;
/*!40000 ALTER TABLE `assets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assets_sites`
--

DROP TABLE IF EXISTS `assets_sites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assets_sites` (
  `assetId` int NOT NULL,
  `siteId` int NOT NULL,
  `alt` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`assetId`,`siteId`),
  KEY `fk_dgjvrlbuyefccqatltpjluncmhdaqownxyzg` (`siteId`),
  CONSTRAINT `fk_dgjvrlbuyefccqatltpjluncmhdaqownxyzg` FOREIGN KEY (`siteId`) REFERENCES `sites` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_heajasnukrzfdrcejwyyrjsxbzzmehxbikjy` FOREIGN KEY (`assetId`) REFERENCES `assets` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assets_sites`
--

LOCK TABLES `assets_sites` WRITE;
/*!40000 ALTER TABLE `assets_sites` DISABLE KEYS */;
/*!40000 ALTER TABLE `assets_sites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `authenticator`
--

DROP TABLE IF EXISTS `authenticator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `authenticator` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `auth2faSecret` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `oldTimestamp` int unsigned DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_yxfxbiodugjsxyzuebjrputjwjoekmhyknus` (`userId`),
  CONSTRAINT `fk_yxfxbiodugjsxyzuebjrputjwjoekmhyknus` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authenticator`
--

LOCK TABLES `authenticator` WRITE;
/*!40000 ALTER TABLE `authenticator` DISABLE KEYS */;
/*!40000 ALTER TABLE `authenticator` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bulkopevents`
--

DROP TABLE IF EXISTS `bulkopevents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bulkopevents` (
  `key` char(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `senderClass` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `eventName` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `timestamp` datetime NOT NULL,
  PRIMARY KEY (`key`,`senderClass`,`eventName`),
  KEY `idx_idbssfduoxvlrfishrcovixnkmippaflhgfc` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bulkopevents`
--

LOCK TABLES `bulkopevents` WRITE;
/*!40000 ALTER TABLE `bulkopevents` DISABLE KEYS */;
/*!40000 ALTER TABLE `bulkopevents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL,
  `groupId` int NOT NULL,
  `parentId` int DEFAULT NULL,
  `deletedWithGroup` tinyint(1) DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_xsszgjjbascyrqoadwvzbzfgzsuuuifktbfg` (`groupId`),
  KEY `fk_jwjusfngghqbukcopcgjjyvtabrshzkzaoha` (`parentId`),
  CONSTRAINT `fk_jwjusfngghqbukcopcgjjyvtabrshzkzaoha` FOREIGN KEY (`parentId`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_opyfreqfezyywlpifhnivkhpubzvrdlvcgbv` FOREIGN KEY (`groupId`) REFERENCES `categorygroups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_wtatrbrouggmkiaqsykqbivycdppxacngqbl` FOREIGN KEY (`id`) REFERENCES `elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorygroups`
--

DROP TABLE IF EXISTS `categorygroups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorygroups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `structureId` int NOT NULL,
  `fieldLayoutId` int DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `defaultPlacement` enum('beginning','end') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'end',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_gcyxfgvwwhdhiwxdnizniktjdbxsjikgitrb` (`name`),
  KEY `idx_hzukahifwoqhhrghvdmggewdohqpeheuvdhi` (`handle`),
  KEY `idx_rvlqpojlnxmbyvqthqbgxcvodfnterflxzjs` (`structureId`),
  KEY `idx_eyjfvxiswmcierrtludkubcapiculqfiygkv` (`fieldLayoutId`),
  KEY `idx_agwppgqbaucryvelwgozdjrscfgrqezfiqxp` (`dateDeleted`),
  CONSTRAINT `fk_bcxgqzuzcdblpaccxtjdvttitkmobthejidh` FOREIGN KEY (`structureId`) REFERENCES `structures` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_epfklypqzukwalwcvxoljbkbtxiaautsdntz` FOREIGN KEY (`fieldLayoutId`) REFERENCES `fieldlayouts` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorygroups`
--

LOCK TABLES `categorygroups` WRITE;
/*!40000 ALTER TABLE `categorygroups` DISABLE KEYS */;
/*!40000 ALTER TABLE `categorygroups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorygroups_sites`
--

DROP TABLE IF EXISTS `categorygroups_sites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorygroups_sites` (
  `id` int NOT NULL AUTO_INCREMENT,
  `groupId` int NOT NULL,
  `siteId` int NOT NULL,
  `hasUrls` tinyint(1) NOT NULL DEFAULT '1',
  `uriFormat` text COLLATE utf8mb4_unicode_ci,
  `template` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_fzocggfugnkzfizmibcnaxeklunoelqdrcgl` (`groupId`,`siteId`),
  KEY `idx_xzcgcfiizjxnkigarahhguscqvlsnftlyrgn` (`siteId`),
  CONSTRAINT `fk_pqtafeylvnlmfujrixpfyjwlrrwqrrviviad` FOREIGN KEY (`groupId`) REFERENCES `categorygroups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_wcvklwyafhnunwqcaefjpijxvqwezkmytnuf` FOREIGN KEY (`siteId`) REFERENCES `sites` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorygroups_sites`
--

LOCK TABLES `categorygroups_sites` WRITE;
/*!40000 ALTER TABLE `categorygroups_sites` DISABLE KEYS */;
/*!40000 ALTER TABLE `categorygroups_sites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `changedattributes`
--

DROP TABLE IF EXISTS `changedattributes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `changedattributes` (
  `elementId` int NOT NULL,
  `siteId` int NOT NULL,
  `attribute` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `propagated` tinyint(1) NOT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`elementId`,`siteId`,`attribute`),
  KEY `idx_ptihxkgfiwynrhgkrucdysbiloovzhfpmhni` (`elementId`,`siteId`,`dateUpdated`),
  KEY `fk_nfaexsqopfjrterszlhuxlkneymzxrdmlyxj` (`siteId`),
  KEY `fk_fhcnardmuvekgbftlriizgqspyrtqefxndah` (`userId`),
  CONSTRAINT `fk_fhcnardmuvekgbftlriizgqspyrtqefxndah` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_nfaexsqopfjrterszlhuxlkneymzxrdmlyxj` FOREIGN KEY (`siteId`) REFERENCES `sites` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_vskqncfzxpvljxmsieslmvoahxnihuuuzdzl` FOREIGN KEY (`elementId`) REFERENCES `elements` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `changedattributes`
--

LOCK TABLES `changedattributes` WRITE;
/*!40000 ALTER TABLE `changedattributes` DISABLE KEYS */;
INSERT INTO `changedattributes` VALUES (2,1,'postDate','2025-09-19 12:22:52',0,1),(2,1,'slug','2025-09-19 12:22:40',0,1),(2,1,'title','2025-09-19 12:22:40',0,1),(3,1,'postDate','2025-09-19 12:22:49',0,1),(3,1,'slug','2025-09-19 12:22:49',0,1),(3,1,'status','2025-09-19 12:22:49',0,1),(3,1,'title','2025-09-19 12:22:49',0,1);
/*!40000 ALTER TABLE `changedattributes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `changedfields`
--

DROP TABLE IF EXISTS `changedfields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `changedfields` (
  `elementId` int NOT NULL,
  `siteId` int NOT NULL,
  `fieldId` int NOT NULL,
  `layoutElementUid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `dateUpdated` datetime NOT NULL,
  `propagated` tinyint(1) NOT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`elementId`,`siteId`,`fieldId`,`layoutElementUid`),
  KEY `idx_ptxdtygmlerxtcvifamkjfnhazxwhczzsefw` (`elementId`,`siteId`,`dateUpdated`),
  KEY `fk_tkomvydfdphxtxfdeapctyfjkilfivkusxsx` (`siteId`),
  KEY `fk_hwplrmuhwcxchzsrkkrchkdruatpofogncqp` (`fieldId`),
  KEY `fk_kdguyqjyswshfusfdvbvgbppnyrfbmuiycww` (`userId`),
  CONSTRAINT `fk_hwplrmuhwcxchzsrkkrchkdruatpofogncqp` FOREIGN KEY (`fieldId`) REFERENCES `fields` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_kdguyqjyswshfusfdvbvgbppnyrfbmuiycww` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_tkomvydfdphxtxfdeapctyfjkilfivkusxsx` FOREIGN KEY (`siteId`) REFERENCES `sites` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_zpctjycufcrhhxmnrsezkctozfyavmspqcio` FOREIGN KEY (`elementId`) REFERENCES `elements` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `changedfields`
--

LOCK TABLES `changedfields` WRITE;
/*!40000 ALTER TABLE `changedfields` DISABLE KEYS */;
INSERT INTO `changedfields` VALUES (2,1,1,'726649ce-87f9-47e3-b11b-8684a22947ec','2025-09-19 12:22:40',0,1),(3,1,2,'0d37199b-4648-4e4d-a11a-6ffb13296dfb','2025-09-19 12:22:49',0,1);
/*!40000 ALTER TABLE `changedfields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contentblocks`
--

DROP TABLE IF EXISTS `contentblocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contentblocks` (
  `id` int NOT NULL,
  `primaryOwnerId` int DEFAULT NULL,
  `fieldId` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_qxnwmyirxdtwlfkggjgfeyihwqplqqoitfjb` (`primaryOwnerId`),
  KEY `idx_efphjwrkugiogswtjjjjpkywkovbotesywhb` (`fieldId`),
  CONSTRAINT `fk_ajbpqsyjpeisbmdjcjfjddazaxbkiipcxhkn` FOREIGN KEY (`primaryOwnerId`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_fzdpnovwmwmobkqbgpsfkkouyighaoniihgy` FOREIGN KEY (`id`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_zstqiudfqchnsctrqoraxjgdvfmnolwzimdf` FOREIGN KEY (`fieldId`) REFERENCES `fields` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contentblocks`
--

LOCK TABLES `contentblocks` WRITE;
/*!40000 ALTER TABLE `contentblocks` DISABLE KEYS */;
/*!40000 ALTER TABLE `contentblocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `craftidtokens`
--

DROP TABLE IF EXISTS `craftidtokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `craftidtokens` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `accessToken` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiryDate` datetime DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_cwxxugifyjriamdusngfresexmbnviheubtd` (`userId`),
  CONSTRAINT `fk_cwxxugifyjriamdusngfresexmbnviheubtd` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `craftidtokens`
--

LOCK TABLES `craftidtokens` WRITE;
/*!40000 ALTER TABLE `craftidtokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `craftidtokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deprecationerrors`
--

DROP TABLE IF EXISTS `deprecationerrors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deprecationerrors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fingerprint` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lastOccurrence` datetime NOT NULL,
  `file` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `line` smallint unsigned DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `traces` json DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_tabcwzmauahsomhwcmhgcmiwirgxqkvgqxzo` (`key`,`fingerprint`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deprecationerrors`
--

LOCK TABLES `deprecationerrors` WRITE;
/*!40000 ALTER TABLE `deprecationerrors` DISABLE KEYS */;
/*!40000 ALTER TABLE `deprecationerrors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `drafts`
--

DROP TABLE IF EXISTS `drafts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drafts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `canonicalId` int DEFAULT NULL,
  `creatorId` int DEFAULT NULL,
  `provisional` tinyint(1) NOT NULL DEFAULT '0',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `trackChanges` tinyint(1) NOT NULL DEFAULT '0',
  `dateLastMerged` datetime DEFAULT NULL,
  `saved` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_ozqroejohwoebyxfhkpkolfzqzrlopqbkxzz` (`creatorId`,`provisional`),
  KEY `idx_rdzgfybshscogvczccgyunmgiappfhgvzehh` (`saved`),
  KEY `fk_evslxjnyouuuzlaaneozwnzilytqocccdwop` (`canonicalId`),
  CONSTRAINT `fk_evslxjnyouuuzlaaneozwnzilytqocccdwop` FOREIGN KEY (`canonicalId`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_fcnwxdwbmpnvqmijexxjyfbzmaxwckouifot` FOREIGN KEY (`creatorId`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `drafts`
--

LOCK TABLES `drafts` WRITE;
/*!40000 ALTER TABLE `drafts` DISABLE KEYS */;
/*!40000 ALTER TABLE `drafts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `elementactivity`
--

DROP TABLE IF EXISTS `elementactivity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `elementactivity` (
  `elementId` int NOT NULL,
  `userId` int NOT NULL,
  `siteId` int NOT NULL,
  `draftId` int DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`elementId`,`userId`,`type`),
  KEY `idx_mvueryjszhtkaylpyzsyupnhxjqewytvfhed` (`elementId`,`timestamp`,`userId`),
  KEY `fk_ucbqkshkydupebgvebqtpempofcmvfllozrs` (`userId`),
  KEY `fk_invibwnqfwqcnijmxyjusdyvkpkvxujdinau` (`siteId`),
  KEY `fk_psyglfaktnkmwuhgcsporrizgskdzcnuuhhu` (`draftId`),
  CONSTRAINT `fk_bywrbrilqvchysndozjcxcbxqpngnyxjnizq` FOREIGN KEY (`elementId`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_invibwnqfwqcnijmxyjusdyvkpkvxujdinau` FOREIGN KEY (`siteId`) REFERENCES `sites` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_psyglfaktnkmwuhgcsporrizgskdzcnuuhhu` FOREIGN KEY (`draftId`) REFERENCES `drafts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ucbqkshkydupebgvebqtpempofcmvfllozrs` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `elementactivity`
--

LOCK TABLES `elementactivity` WRITE;
/*!40000 ALTER TABLE `elementactivity` DISABLE KEYS */;
INSERT INTO `elementactivity` VALUES (2,1,1,NULL,'save','2025-09-19 12:22:52'),(3,1,1,NULL,'save','2025-09-19 12:22:49');
/*!40000 ALTER TABLE `elementactivity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `elements`
--

DROP TABLE IF EXISTS `elements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `elements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `canonicalId` int DEFAULT NULL,
  `draftId` int DEFAULT NULL,
  `revisionId` int DEFAULT NULL,
  `fieldLayoutId` int DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `archived` tinyint(1) NOT NULL DEFAULT '0',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateLastMerged` datetime DEFAULT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `deletedWithOwner` tinyint(1) DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_jtzoiyqgamfbdfzqhblojvypmoaxbkrqgsey` (`dateDeleted`),
  KEY `idx_jnqvlrnsfvlmajqslwzikocqdfmdiajpyvmm` (`fieldLayoutId`),
  KEY `idx_zuwhurgnyrcxebaniiwouxfhdcovscoblmhh` (`type`),
  KEY `idx_mggdcareryszjqgufjharsfmgfwggrjsdkak` (`enabled`),
  KEY `idx_rkzqjqiywwcfuzkamashucxjyzsodmrpxlny` (`canonicalId`),
  KEY `idx_kahgamsyvopvpsoglxkiktdumsvhznmyfuxr` (`archived`,`dateCreated`),
  KEY `idx_dumkucgfzlryazanvszwthiqyjtxgfzpfqpj` (`archived`,`dateDeleted`,`draftId`,`revisionId`,`canonicalId`),
  KEY `idx_bcdeznnuiiphzxcozhffmnihwszpmxcfhqjl` (`archived`,`dateDeleted`,`draftId`,`revisionId`,`canonicalId`,`enabled`),
  KEY `fk_awjrzfrmnuwqcrcseukjeprnjdslauxiahpo` (`draftId`),
  KEY `fk_xdcgmdghhyuhtwlydcszpmzrviznpkdhupvf` (`revisionId`),
  CONSTRAINT `fk_awjrzfrmnuwqcrcseukjeprnjdslauxiahpo` FOREIGN KEY (`draftId`) REFERENCES `drafts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rlexccvufpdqilpvvrwbfymxaegaeyomlyra` FOREIGN KEY (`canonicalId`) REFERENCES `elements` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_shdhbvoyywbxfwzwxcceqioyfycphujbrfoo` FOREIGN KEY (`fieldLayoutId`) REFERENCES `fieldlayouts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_xdcgmdghhyuhtwlydcszpmzrviznpkdhupvf` FOREIGN KEY (`revisionId`) REFERENCES `revisions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `elements`
--

LOCK TABLES `elements` WRITE;
/*!40000 ALTER TABLE `elements` DISABLE KEYS */;
INSERT INTO `elements` VALUES (1,NULL,NULL,NULL,NULL,'craft\\elements\\User',1,0,'2025-09-19 12:19:03','2025-09-19 12:19:03',NULL,NULL,NULL,'cd2c4753-5b1c-487e-985c-9a2d90139a35'),(2,NULL,NULL,NULL,2,'craft\\elements\\Entry',1,0,'2025-09-19 12:22:34','2025-09-19 12:22:52',NULL,NULL,NULL,'b36c1dee-987a-4209-8558-00a4336ad921'),(3,NULL,NULL,NULL,1,'craft\\elements\\Entry',1,0,'2025-09-19 12:22:40','2025-09-19 12:22:49',NULL,NULL,NULL,'b3b88466-da0d-4d88-bdab-763af9aaeb89'),(4,2,NULL,1,2,'craft\\elements\\Entry',1,0,'2025-09-19 12:22:52','2025-09-19 12:22:52',NULL,NULL,NULL,'7cb6b433-0153-4aa0-abe0-47b15fa89387'),(5,3,NULL,2,1,'craft\\elements\\Entry',1,0,'2025-09-19 12:22:49','2025-09-19 12:22:52',NULL,NULL,NULL,'d6e27cda-417a-4427-8093-3b8f68e2c8ee');
/*!40000 ALTER TABLE `elements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `elements_bulkops`
--

DROP TABLE IF EXISTS `elements_bulkops`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `elements_bulkops` (
  `elementId` int NOT NULL,
  `key` char(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `timestamp` datetime NOT NULL,
  PRIMARY KEY (`elementId`,`key`),
  KEY `idx_qlpgpveqckvammznnezmshwhlytelowlfjzi` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `elements_bulkops`
--

LOCK TABLES `elements_bulkops` WRITE;
/*!40000 ALTER TABLE `elements_bulkops` DISABLE KEYS */;
/*!40000 ALTER TABLE `elements_bulkops` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `elements_owners`
--

DROP TABLE IF EXISTS `elements_owners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `elements_owners` (
  `elementId` int NOT NULL,
  `ownerId` int NOT NULL,
  `sortOrder` smallint unsigned NOT NULL,
  PRIMARY KEY (`elementId`,`ownerId`),
  KEY `fk_rrvewvmwvxjlkskgyejasplztvjcogxqdigl` (`ownerId`),
  CONSTRAINT `fk_rrvewvmwvxjlkskgyejasplztvjcogxqdigl` FOREIGN KEY (`ownerId`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ueyngkddujqxztdffdwfpejtzfcpptgdkzwq` FOREIGN KEY (`elementId`) REFERENCES `elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `elements_owners`
--

LOCK TABLES `elements_owners` WRITE;
/*!40000 ALTER TABLE `elements_owners` DISABLE KEYS */;
INSERT INTO `elements_owners` VALUES (3,2,1),(5,4,1);
/*!40000 ALTER TABLE `elements_owners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `elements_sites`
--

DROP TABLE IF EXISTS `elements_sites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `elements_sites` (
  `id` int NOT NULL AUTO_INCREMENT,
  `elementId` int NOT NULL,
  `siteId` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uri` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` json DEFAULT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_lfnmcvyjdqtfmtsngcnjyhdboprttgbwvtqv` (`elementId`,`siteId`),
  KEY `idx_dubsyqgmbsggxbrmdarsyypiwpzkplahpfwx` (`siteId`),
  KEY `idx_kecuocjgefpspzluzbyzljjuyoyjigplucqt` (`title`,`siteId`),
  KEY `idx_yvuwaoxyruypbqdyxnlttohodvnrhnwuurld` (`slug`,`siteId`),
  KEY `idx_buwpjxqjzkwvfrxdioazyqehavhtjebmeifi` (`enabled`),
  KEY `idx_tchzerjcgwtrulrqhsfuppignmujmcrjcwes` (`uri`,`siteId`),
  CONSTRAINT `fk_heutheiqewoodzssowlurfpdquoshnbejxog` FOREIGN KEY (`elementId`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_kbnswynuamfpdbuyxziehbdwignwnjuecjgo` FOREIGN KEY (`siteId`) REFERENCES `sites` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `elements_sites`
--

LOCK TABLES `elements_sites` WRITE;
/*!40000 ALTER TABLE `elements_sites` DISABLE KEYS */;
INSERT INTO `elements_sites` VALUES (1,1,1,NULL,NULL,NULL,NULL,1,'2025-09-19 12:19:03','2025-09-19 12:19:03','814ddd11-0644-44e8-9b7b-3adc22c3e915'),(2,2,1,'Something','something',NULL,NULL,1,'2025-09-19 12:22:34','2025-09-19 12:22:40','7fa75481-ef32-48d0-9c13-64fd59e5c103'),(3,3,1,'Matrix','matrix',NULL,'{\"0d37199b-4648-4e4d-a11a-6ffb13296dfb\": \"<p>CKeditor</p>\"}',1,'2025-09-19 12:22:40','2025-09-19 12:22:49','841058b4-5829-4f79-a14e-639e3d5de582'),(4,4,1,'Something','something',NULL,NULL,1,'2025-09-19 12:22:52','2025-09-19 12:22:52','a3d9a1c3-9514-43fd-82a3-b0d0baf7f3bc'),(5,5,1,'Matrix','matrix',NULL,'{\"0d37199b-4648-4e4d-a11a-6ffb13296dfb\": \"<p>CKeditor</p>\"}',1,'2025-09-19 12:22:52','2025-09-19 12:22:52','23535a99-1dac-4f09-8df1-cfc8c1787087');
/*!40000 ALTER TABLE `elements_sites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entries`
--

DROP TABLE IF EXISTS `entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entries` (
  `id` int NOT NULL,
  `sectionId` int DEFAULT NULL,
  `parentId` int DEFAULT NULL,
  `primaryOwnerId` int DEFAULT NULL,
  `fieldId` int DEFAULT NULL,
  `typeId` int NOT NULL,
  `postDate` datetime DEFAULT NULL,
  `expiryDate` datetime DEFAULT NULL,
  `status` enum('live','pending','expired') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'live',
  `deletedWithEntryType` tinyint(1) DEFAULT NULL,
  `deletedWithSection` tinyint(1) DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_wnvojqurlndlxnmicxjdczncaswltlfwelcc` (`postDate`),
  KEY `idx_mwnvrboxqdxrtzdujvecekycaiecfafiouug` (`expiryDate`),
  KEY `idx_bpfirtrtbfypejiexpztjpbxfxiqoqwelytd` (`status`),
  KEY `idx_pafaqftziywecbhlbitdeatjpxeppcqjunua` (`sectionId`),
  KEY `idx_rkrssufjjpobjntmsvnspvgxtcooostlmcml` (`typeId`),
  KEY `idx_udysgxrmwcdwoxzflhabxqnhhraafyovotoa` (`primaryOwnerId`),
  KEY `idx_rtvxligpvmxcgxixqbaehxyxwjffmvrobtus` (`fieldId`),
  KEY `fk_ygeynwnoczvvlgvxjuccxkmoslxlrbokrmdl` (`parentId`),
  CONSTRAINT `fk_dfmlxlrsloexxkdlojwzanlcclwefispvqjf` FOREIGN KEY (`typeId`) REFERENCES `entrytypes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_dntdbkjhypnnnmszsjruoundmtsvhxyeanqn` FOREIGN KEY (`primaryOwnerId`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_nperbaupdzbvcpmhzpkoejoslcwkpcbdfmye` FOREIGN KEY (`sectionId`) REFERENCES `sections` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_xaxsqlczmaycrriilqamyezkebyihjbskzvx` FOREIGN KEY (`fieldId`) REFERENCES `fields` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ygeynwnoczvvlgvxjuccxkmoslxlrbokrmdl` FOREIGN KEY (`parentId`) REFERENCES `entries` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_zyxghdqaazfnghztjpuagixzygnnjgqqhfxh` FOREIGN KEY (`id`) REFERENCES `elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entries`
--

LOCK TABLES `entries` WRITE;
/*!40000 ALTER TABLE `entries` DISABLE KEYS */;
INSERT INTO `entries` VALUES (2,1,NULL,NULL,NULL,2,'2025-09-19 12:22:00',NULL,'live',NULL,NULL,'2025-09-19 12:22:34','2025-09-19 12:22:52'),(3,NULL,NULL,2,1,1,'2025-09-19 12:22:00',NULL,'live',NULL,NULL,'2025-09-19 12:22:40','2025-09-19 12:22:49'),(4,1,NULL,NULL,NULL,2,'2025-09-19 12:22:00',NULL,'live',NULL,NULL,'2025-09-19 12:22:52','2025-09-19 12:22:52'),(5,NULL,NULL,4,1,1,'2025-09-19 12:22:00',NULL,'live',NULL,NULL,'2025-09-19 12:22:52','2025-09-19 12:22:52');
/*!40000 ALTER TABLE `entries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entries_authors`
--

DROP TABLE IF EXISTS `entries_authors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entries_authors` (
  `entryId` int NOT NULL,
  `authorId` int NOT NULL,
  `sortOrder` smallint unsigned NOT NULL,
  PRIMARY KEY (`entryId`,`authorId`),
  KEY `idx_osrenoythczmtqxxocsrsswtirojjdehouti` (`authorId`),
  KEY `idx_slxkinivnhcqmiqjdhfswbkgjpeowalzurnc` (`entryId`,`sortOrder`),
  CONSTRAINT `fk_gyotecxvdirhwdhvfccfjmwskoqsfaqzbcjy` FOREIGN KEY (`entryId`) REFERENCES `entries` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rtcmdrbpttuzerdndvwbhzsrhpsbtjjxoltv` FOREIGN KEY (`authorId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entries_authors`
--

LOCK TABLES `entries_authors` WRITE;
/*!40000 ALTER TABLE `entries_authors` DISABLE KEYS */;
INSERT INTO `entries_authors` VALUES (2,1,1),(4,1,1);
/*!40000 ALTER TABLE `entries_authors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entrytypes`
--

DROP TABLE IF EXISTS `entrytypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entrytypes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fieldLayoutId` int DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasTitleField` tinyint(1) NOT NULL DEFAULT '1',
  `titleTranslationMethod` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'site',
  `titleTranslationKeyFormat` text COLLATE utf8mb4_unicode_ci,
  `titleFormat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `showSlugField` tinyint(1) DEFAULT '1',
  `slugTranslationMethod` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'site',
  `slugTranslationKeyFormat` text COLLATE utf8mb4_unicode_ci,
  `showStatusField` tinyint(1) DEFAULT '1',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_iwnbbdmxhzfrcbqrwrxmbnublylbrgakpdlh` (`fieldLayoutId`),
  KEY `idx_hlbziobzwxiuduawyarshmmbbxafkcklqanz` (`dateDeleted`),
  CONSTRAINT `fk_xejgjohdfkbzfneflvjnqoaosbrhgmsjlcwc` FOREIGN KEY (`fieldLayoutId`) REFERENCES `fieldlayouts` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entrytypes`
--

LOCK TABLES `entrytypes` WRITE;
/*!40000 ALTER TABLE `entrytypes` DISABLE KEYS */;
INSERT INTO `entrytypes` VALUES (1,1,'MatrixEntryType','matrixentrytype',NULL,NULL,NULL,1,'site',NULL,NULL,1,'site',NULL,1,'2025-09-19 12:21:27','2025-09-19 12:21:27',NULL,'65344691-53a7-4f00-8123-3ba26be6fc47'),(2,2,'TestEntryType','testentrytype',NULL,NULL,NULL,1,'site',NULL,NULL,1,'site',NULL,1,'2025-09-19 12:21:29','2025-09-19 12:21:29',NULL,'43335d9c-7d2d-4318-910c-ee5153fa616b');
/*!40000 ALTER TABLE `entrytypes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fieldlayouts`
--

DROP TABLE IF EXISTS `fieldlayouts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fieldlayouts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `config` json DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_umzgsixyrwnforpaacwukhmxgncemhsgrcny` (`dateDeleted`),
  KEY `idx_yxrqewouhuvydnvkjkhkybrqsulpxyiddait` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fieldlayouts`
--

LOCK TABLES `fieldlayouts` WRITE;
/*!40000 ALTER TABLE `fieldlayouts` DISABLE KEYS */;
INSERT INTO `fieldlayouts` VALUES (1,'craft\\elements\\Entry','{\"tabs\": [{\"uid\": \"f19ac06a-dfb8-4787-b24a-c7195f287fb1\", \"name\": \"Content\", \"elements\": [{\"id\": null, \"max\": null, \"min\": null, \"tip\": null, \"uid\": \"ef223c38-0067-4c51-9f4e-d0f29cbed122\", \"name\": null, \"size\": null, \"step\": null, \"type\": \"craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField\", \"class\": null, \"label\": null, \"title\": null, \"width\": 100, \"warning\": null, \"disabled\": false, \"readonly\": false, \"required\": true, \"dateAdded\": \"2025-09-19T12:20:09+00:00\", \"inputType\": null, \"autocorrect\": true, \"orientation\": null, \"placeholder\": null, \"autocomplete\": false, \"instructions\": null, \"userCondition\": null, \"autocapitalize\": true, \"includeInCards\": false, \"providesThumbs\": false, \"labelAttributes\": [], \"elementCondition\": null, \"containerAttributes\": [], \"inputContainerAttributes\": []}, {\"tip\": null, \"uid\": \"0d37199b-4648-4e4d-a11a-6ffb13296dfb\", \"type\": \"craft\\\\fieldlayoutelements\\\\CustomField\", \"label\": \"Content\", \"width\": 100, \"handle\": \"content\", \"warning\": null, \"fieldUid\": \"4617df52-638d-4b48-a0de-f17d6826eb9c\", \"required\": false, \"dateAdded\": \"2025-09-19T12:22:27+00:00\", \"instructions\": null, \"editCondition\": null, \"userCondition\": null, \"includeInCards\": false, \"providesThumbs\": false, \"elementCondition\": null}], \"userCondition\": null, \"elementCondition\": null}], \"cardView\": [], \"generatedFields\": [], \"cardThumbAlignment\": \"end\"}','2025-09-19 12:21:27','2025-09-19 12:22:27',NULL,'bb02f9c6-1558-41b3-b592-eec31d963b7f'),(2,'craft\\elements\\Entry','{\"tabs\": [{\"uid\": \"0764dede-1a3f-4d4a-91e5-44cfa6613c01\", \"name\": \"Content\", \"elements\": [{\"id\": null, \"max\": null, \"min\": null, \"tip\": null, \"uid\": \"74e6d1ed-ebd6-4f50-b86b-11c762cc11d7\", \"name\": null, \"size\": null, \"step\": null, \"type\": \"craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField\", \"class\": null, \"label\": null, \"title\": null, \"width\": 100, \"warning\": null, \"disabled\": false, \"readonly\": false, \"required\": true, \"dateAdded\": \"2025-09-19T12:19:47+00:00\", \"inputType\": null, \"autocorrect\": true, \"orientation\": null, \"placeholder\": null, \"autocomplete\": false, \"instructions\": null, \"userCondition\": null, \"autocapitalize\": true, \"includeInCards\": false, \"providesThumbs\": false, \"labelAttributes\": [], \"elementCondition\": null, \"containerAttributes\": [], \"inputContainerAttributes\": []}, {\"tip\": null, \"uid\": \"726649ce-87f9-47e3-b11b-8684a22947ec\", \"type\": \"craft\\\\fieldlayoutelements\\\\CustomField\", \"label\": null, \"width\": 100, \"handle\": null, \"warning\": null, \"fieldUid\": \"02dbd1e4-b8d8-4099-bb9b-6623b0486fd8\", \"required\": false, \"dateAdded\": \"2025-09-19T12:21:29+00:00\", \"instructions\": null, \"editCondition\": null, \"userCondition\": null, \"includeInCards\": false, \"providesThumbs\": false, \"elementCondition\": null}], \"userCondition\": null, \"elementCondition\": null}], \"cardView\": [], \"generatedFields\": [], \"cardThumbAlignment\": \"end\"}','2025-09-19 12:21:29','2025-09-19 12:21:29',NULL,'9e1d9650-86e1-482e-8c4a-617ecd70eb90');
/*!40000 ALTER TABLE `fieldlayouts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fields`
--

DROP TABLE IF EXISTS `fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fields` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `context` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'global',
  `columnSuffix` char(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instructions` text COLLATE utf8mb4_unicode_ci,
  `searchable` tinyint(1) NOT NULL DEFAULT '1',
  `translationMethod` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `translationKeyFormat` text COLLATE utf8mb4_unicode_ci,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `settings` text COLLATE utf8mb4_unicode_ci,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_aevdvnrawkoqeshepvzfzrevlhakvnmuneaq` (`handle`,`context`),
  KEY `idx_sfklcduugrabdjsvsoeafsfbgtldmmjuhudl` (`context`),
  KEY `idx_twjjqwwrtqanmzikmcvblivztqzlkvsvbpab` (`dateDeleted`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fields`
--

LOCK TABLES `fields` WRITE;
/*!40000 ALTER TABLE `fields` DISABLE KEYS */;
INSERT INTO `fields` VALUES (1,'Content','content','global',NULL,NULL,0,'site',NULL,'craft\\fields\\Matrix','{\"createButtonLabel\":null,\"defaultIndexViewMode\":\"cards\",\"enableVersioning\":false,\"entryTypes\":[{\"uid\":\"65344691-53a7-4f00-8123-3ba26be6fc47\",\"group\":\"General\"}],\"includeTableView\":false,\"maxEntries\":null,\"minEntries\":null,\"pageSize\":50,\"propagationKeyFormat\":null,\"propagationMethod\":\"all\",\"showCardsInGrid\":false,\"viewMode\":\"cards\"}','2025-09-19 12:21:28','2025-09-19 12:21:28',NULL,'02dbd1e4-b8d8-4099-bb9b-6623b0486fd8'),(2,'Rich Text','richText','global',NULL,NULL,0,'none',NULL,'craft\\ckeditor\\Field','{\"availableTransforms\":\"\",\"availableVolumes\":\"\",\"characterLimit\":null,\"ckeConfig\":\"6bd7cd2f-01ca-45a9-b366-6e0b89c6939e\",\"createButtonLabel\":null,\"defaultTransform\":null,\"expandEntryButtons\":false,\"fullGraphqlData\":true,\"parseEmbeds\":false,\"purifierConfig\":null,\"purifyHtml\":true,\"showUnpermittedFiles\":false,\"showUnpermittedVolumes\":false,\"showWordCount\":false,\"sourceEditingGroups\":[\"__ADMINS__\"],\"wordLimit\":null}','2025-09-19 12:22:15','2025-09-19 12:22:15',NULL,'4617df52-638d-4b48-a0de-f17d6826eb9c');
/*!40000 ALTER TABLE `fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `globalsets`
--

DROP TABLE IF EXISTS `globalsets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `globalsets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fieldLayoutId` int DEFAULT NULL,
  `sortOrder` smallint unsigned DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_abzsjazgjoklkfrmyxctlvwefgufovqvkyrb` (`name`),
  KEY `idx_scuqlkxdnceoqkoznmyhhfuxdqzmuhbbsqbh` (`handle`),
  KEY `idx_dexplpzmyzmpybpgmgqnlyzjwsdajvqlnqjk` (`fieldLayoutId`),
  KEY `idx_ehymfbmvjfwyuvgghbuonesdpwcqtscyfico` (`sortOrder`),
  CONSTRAINT `fk_hngijclrfyvxukttxbcyxjwkozahqfdwyzuy` FOREIGN KEY (`id`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_hylitblpptddtzeutlqqrbutlnefhurvytct` FOREIGN KEY (`fieldLayoutId`) REFERENCES `fieldlayouts` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `globalsets`
--

LOCK TABLES `globalsets` WRITE;
/*!40000 ALTER TABLE `globalsets` DISABLE KEYS */;
/*!40000 ALTER TABLE `globalsets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gqlschemas`
--

DROP TABLE IF EXISTS `gqlschemas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gqlschemas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `scope` json DEFAULT NULL,
  `isPublic` tinyint(1) NOT NULL DEFAULT '0',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gqlschemas`
--

LOCK TABLES `gqlschemas` WRITE;
/*!40000 ALTER TABLE `gqlschemas` DISABLE KEYS */;
INSERT INTO `gqlschemas` VALUES (1,'Public Schema','[]',1,'2025-09-19 12:22:54','2025-09-19 12:22:54','e8005fd6-400c-4383-a595-8ada2e7b069a');
/*!40000 ALTER TABLE `gqlschemas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gqltokens`
--

DROP TABLE IF EXISTS `gqltokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gqltokens` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `accessToken` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `expiryDate` datetime DEFAULT NULL,
  `lastUsed` datetime DEFAULT NULL,
  `schemaId` int DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_goilrgzosbcjtjlknjxbqkjbklxbnpsodibs` (`accessToken`),
  UNIQUE KEY `idx_zcwnungispdkwttrucayjmuewestclcgpduk` (`name`),
  KEY `fk_daorqtdylsgcnzwwvzaivjgjgidxtzkrplyj` (`schemaId`),
  CONSTRAINT `fk_daorqtdylsgcnzwwvzaivjgjgidxtzkrplyj` FOREIGN KEY (`schemaId`) REFERENCES `gqlschemas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gqltokens`
--

LOCK TABLES `gqltokens` WRITE;
/*!40000 ALTER TABLE `gqltokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `gqltokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `imagetransformindex`
--

DROP TABLE IF EXISTS `imagetransformindex`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `imagetransformindex` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assetId` int NOT NULL,
  `transformer` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `format` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transformString` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fileExists` tinyint(1) NOT NULL DEFAULT '0',
  `inProgress` tinyint(1) NOT NULL DEFAULT '0',
  `error` tinyint(1) NOT NULL DEFAULT '0',
  `dateIndexed` datetime DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_bkewgxedxamceglqbywgshyoeypkworaqqvr` (`assetId`,`transformString`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imagetransformindex`
--

LOCK TABLES `imagetransformindex` WRITE;
/*!40000 ALTER TABLE `imagetransformindex` DISABLE KEYS */;
/*!40000 ALTER TABLE `imagetransformindex` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `imagetransforms`
--

DROP TABLE IF EXISTS `imagetransforms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `imagetransforms` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mode` enum('stretch','fit','crop','letterbox') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'crop',
  `position` enum('top-left','top-center','top-right','center-left','center-center','center-right','bottom-left','bottom-center','bottom-right') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'center-center',
  `width` int unsigned DEFAULT NULL,
  `height` int unsigned DEFAULT NULL,
  `format` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quality` int DEFAULT NULL,
  `interlace` enum('none','line','plane','partition') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `fill` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upscale` tinyint(1) NOT NULL DEFAULT '1',
  `parameterChangeTime` datetime DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_avisjvspelmlocqfuwysbimkpyiivbsdkhia` (`name`),
  KEY `idx_qmlceofuwmwmuhvqoqcujbbehtlploqeprgx` (`handle`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imagetransforms`
--

LOCK TABLES `imagetransforms` WRITE;
/*!40000 ALTER TABLE `imagetransforms` DISABLE KEYS */;
/*!40000 ALTER TABLE `imagetransforms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `info`
--

DROP TABLE IF EXISTS `info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `info` (
  `id` int NOT NULL AUTO_INCREMENT,
  `version` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `schemaVersion` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `maintenance` tinyint(1) NOT NULL DEFAULT '0',
  `configVersion` char(12) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '000000000000',
  `fieldVersion` char(12) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '000000000000',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `info`
--

LOCK TABLES `info` WRITE;
/*!40000 ALTER TABLE `info` DISABLE KEYS */;
INSERT INTO `info` VALUES (1,'5.8.17','5.8.0.3',0,'fomgfzgfgauj','3@kuzxjmmawp','2025-09-19 12:19:03','2025-09-19 12:22:54','f52e3f24-0a22-46db-80f1-a893fc0d7fa7');
/*!40000 ALTER TABLE `info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `track` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applyTime` datetime NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_vwpuccuolddhizphpiogcnznvqrntorutqoj` (`track`,`name`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'craft','Install','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','513f81c1-aad8-4e71-bfd8-08d987f8105c'),(2,'craft','m221101_115859_create_entries_authors_table','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','4c0602eb-fd55-49c6-b471-360bfc6ed5e6'),(3,'craft','m221107_112121_add_max_authors_to_sections','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','ce8375e1-79af-478a-869e-fe6891e72924'),(4,'craft','m221205_082005_translatable_asset_alt_text','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','cbfcb573-4b8c-44cc-8014-c423d405be12'),(5,'craft','m230314_110309_add_authenticator_table','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','0489def3-2e5a-4f0b-ab83-c8d75daafe53'),(6,'craft','m230314_111234_add_webauthn_table','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','ebacb912-98ef-4352-98c7-e4d5a4703319'),(7,'craft','m230503_120303_add_recoverycodes_table','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','44e861be-3cbf-4a63-b2b5-71e500943daf'),(8,'craft','m230511_000000_field_layout_configs','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','958bf8c7-b3fe-4ea8-a9f1-9a99d689d9bc'),(9,'craft','m230511_215903_content_refactor','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','4444b21e-3967-4b70-9262-0eafa82e0054'),(10,'craft','m230524_000000_add_entry_type_show_slug_field','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','6c082264-16e5-4c1e-a8f0-c933ee550b52'),(11,'craft','m230524_000001_entry_type_icons','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','c4695a76-e551-469f-bf2f-0c861d8c5370'),(12,'craft','m230524_000002_entry_type_colors','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','3073fef1-eed7-47e5-adc8-4536c25e8d1b'),(13,'craft','m230524_220029_global_entry_types','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','56a93d0a-aede-4d85-8834-1491ae2472de'),(14,'craft','m230531_123004_add_entry_type_show_status_field','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','efbef302-074b-40dc-b700-1dfd492198bc'),(15,'craft','m230607_102049_add_entrytype_slug_translation_columns','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','334a4335-7649-4f18-8c6b-b0548369f677'),(16,'craft','m230616_173810_kill_field_groups','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','a28e9947-cacd-4a01-a2e4-94b0eeb6ee60'),(17,'craft','m230616_183820_remove_field_name_limit','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','2ee885d2-16fe-4ea2-a478-67714a8a8050'),(18,'craft','m230617_070415_entrify_matrix_blocks','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','5f475448-4595-4203-bbbd-061d10981f45'),(19,'craft','m230710_162700_element_activity','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','a5fd9918-e8a1-4946-bfcf-91bbf62c6ab2'),(20,'craft','m230820_162023_fix_cache_id_type','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','6d446225-4291-48fb-ab22-8ef0f434bc4f'),(21,'craft','m230826_094050_fix_session_id_type','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','17c1d7bb-e68a-4d4d-9628-c38cb0122f0b'),(22,'craft','m230904_190356_address_fields','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','a574c7b3-b9ef-45a2-8f6a-68594eeb56ff'),(23,'craft','m230928_144045_add_subpath_to_volumes','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','37e43114-1f7a-43fb-b860-a8d0d964de10'),(24,'craft','m231013_185640_changedfields_amend_primary_key','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','5ebf0430-00da-49de-9855-0677bc12599e'),(25,'craft','m231213_030600_element_bulk_ops','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','7df2cfa4-7354-415c-ad9f-ea80c1e114fe'),(26,'craft','m240129_150719_sites_language_amend_length','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','1a0c0c58-7b6f-4f7e-8726-9316ed60eb7c'),(27,'craft','m240206_035135_convert_json_columns','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','6c27126d-86a7-4eac-87fa-f637a9712837'),(28,'craft','m240207_182452_address_line_3','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','333c974a-37ca-4a91-a729-f6293c7e6c24'),(29,'craft','m240302_212719_solo_preview_targets','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','e5485715-4df1-4c53-8b90-9101aa9aa173'),(30,'craft','m240619_091352_add_auth_2fa_timestamp','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','4097cef5-9b58-4f02-91a6-2abc40218818'),(31,'craft','m240723_214330_drop_bulkop_fk','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','fae6c266-23ab-41d4-ac30-2f259e5bce51'),(32,'craft','m240731_053543_soft_delete_fields','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','0995771b-0f4d-46a3-91cc-71db894d8803'),(33,'craft','m240805_154041_sso_identities','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','fa716fa0-34f2-49e3-9093-6e10c8e49a03'),(34,'craft','m240926_202248_track_entries_deleted_with_section','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','7fb15d4e-b207-4ca2-83d3-3ebf31a57dff'),(35,'craft','m241120_190905_user_affiliated_sites','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','0f7fb7d9-2a35-4a6b-a236-0d32314d9f66'),(36,'craft','m241125_122914_add_viewUsers_permission','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','e58c4559-4b99-460f-b609-76f3f0375538'),(37,'craft','m250119_135304_entry_type_overrides','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','7cf8f9a2-6591-427a-bee0-59a396bc2513'),(38,'craft','m250206_135036_search_index_queue','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','a0957ddc-ce54-4618-87c4-ae4a03a108ec'),(39,'craft','m250207_172349_bulkop_events','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','4773b5e3-32bb-46bf-b626-406050576901'),(40,'craft','m250315_131608_unlimited_authors','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','9a27fd78-39e7-4471-9a43-9c5064deb225'),(41,'craft','m250403_171253_static_statuses','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','137270fb-c1ea-4893-91d5-d10ebcde4c16'),(42,'craft','m250512_164202_asset_mime_types','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','30b33a88-4ed4-47bc-8c86-96243d22f903'),(43,'craft','m250522_090843_add_deleteEntriesForSite_and_deletePeerEntriesForSite_permissions','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','215b6f76-6368-49a0-91a2-ff457e320bea'),(44,'craft','m250531_183058_content_blocks','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','64bc6a80-afd4-443f-8c5c-d6267b50a878'),(45,'craft','m250623_105031_entry_type_descriptions','2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:19:03','cb156a1e-5d02-46f2-8c96-e997a51021b3'),(46,'plugin:ckeditor','Install','2025-09-19 12:21:43','2025-09-19 12:21:43','2025-09-19 12:21:43','96bc9dad-0886-479e-99d6-ba9c05ce3b61'),(47,'plugin:ckeditor','m230408_163704_v3_upgrade','2025-09-19 12:21:43','2025-09-19 12:21:43','2025-09-19 12:21:43','0df01209-9e7a-442b-937a-909a88346131');
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plugins`
--

DROP TABLE IF EXISTS `plugins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `plugins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `version` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `schemaVersion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `installDate` datetime NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_zkflyblzmosefzdtdmjkayvrnyckqnmjslxh` (`handle`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plugins`
--

LOCK TABLES `plugins` WRITE;
/*!40000 ALTER TABLE `plugins` DISABLE KEYS */;
INSERT INTO `plugins` VALUES (1,'ckeditor','4.10.1','3.0.0.0','2025-09-19 12:21:43','2025-09-19 12:21:43','2025-09-19 12:21:43','74f88b4a-7fdf-4711-8876-67febe98aa95');
/*!40000 ALTER TABLE `plugins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projectconfig`
--

DROP TABLE IF EXISTS `projectconfig`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projectconfig` (
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`path`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projectconfig`
--

LOCK TABLES `projectconfig` WRITE;
/*!40000 ALTER TABLE `projectconfig` DISABLE KEYS */;
INSERT INTO `projectconfig` VALUES ('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.headingLevels.0','1'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.headingLevels.1','2'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.headingLevels.2','3'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.headingLevels.3','4'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.headingLevels.4','5'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.headingLevels.5','6'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.name','\"Simple\"'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.toolbar.0','\"heading\"'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.toolbar.1','\"|\"'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.toolbar.2','\"bold\"'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.toolbar.3','\"italic\"'),('ckeditor.configs.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e.toolbar.4','\"link\"'),('dateModified','1758284574'),('email.fromEmail','\"hello@example.com\"'),('email.fromName','\"Test\"'),('email.transportType','\"craft\\\\mail\\\\transportadapters\\\\Sendmail\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.color','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.description','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.cardThumbAlignment','\"end\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elementCondition','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.autocapitalize','true'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.autocomplete','false'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.autocorrect','true'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.class','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.dateAdded','\"2025-09-19T12:19:47+00:00\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.disabled','false'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.elementCondition','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.id','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.includeInCards','false'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.inputType','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.instructions','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.label','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.max','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.min','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.name','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.orientation','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.placeholder','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.providesThumbs','false'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.readonly','false'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.required','true'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.size','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.step','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.tip','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.title','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.type','\"craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.uid','\"74e6d1ed-ebd6-4f50-b86b-11c762cc11d7\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.userCondition','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.warning','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.0.width','100'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.dateAdded','\"2025-09-19T12:21:29+00:00\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.editCondition','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.elementCondition','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.fieldUid','\"02dbd1e4-b8d8-4099-bb9b-6623b0486fd8\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.handle','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.includeInCards','false'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.instructions','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.label','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.providesThumbs','false'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.required','false'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.tip','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.type','\"craft\\\\fieldlayoutelements\\\\CustomField\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.uid','\"726649ce-87f9-47e3-b11b-8684a22947ec\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.userCondition','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.warning','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.elements.1.width','100'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.name','\"Content\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.uid','\"0764dede-1a3f-4d4a-91e5-44cfa6613c01\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.fieldLayouts.9e1d9650-86e1-482e-8c4a-617ecd70eb90.tabs.0.userCondition','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.handle','\"testentrytype\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.hasTitleField','true'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.icon','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.name','\"TestEntryType\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.showSlugField','true'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.showStatusField','true'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.slugTranslationKeyFormat','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.slugTranslationMethod','\"site\"'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.titleFormat','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.titleTranslationKeyFormat','null'),('entryTypes.43335d9c-7d2d-4318-910c-ee5153fa616b.titleTranslationMethod','\"site\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.color','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.description','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.cardThumbAlignment','\"end\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elementCondition','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.autocapitalize','true'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.autocomplete','false'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.autocorrect','true'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.class','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.dateAdded','\"2025-09-19T12:20:09+00:00\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.disabled','false'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.elementCondition','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.id','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.includeInCards','false'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.inputType','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.instructions','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.label','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.max','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.min','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.name','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.orientation','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.placeholder','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.providesThumbs','false'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.readonly','false'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.required','true'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.size','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.step','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.tip','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.title','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.type','\"craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.uid','\"ef223c38-0067-4c51-9f4e-d0f29cbed122\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.userCondition','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.warning','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.0.width','100'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.dateAdded','\"2025-09-19T12:22:27+00:00\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.editCondition','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.elementCondition','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.fieldUid','\"4617df52-638d-4b48-a0de-f17d6826eb9c\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.handle','\"content\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.includeInCards','false'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.instructions','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.label','\"Content\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.providesThumbs','false'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.required','false'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.tip','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.type','\"craft\\\\fieldlayoutelements\\\\CustomField\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.uid','\"0d37199b-4648-4e4d-a11a-6ffb13296dfb\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.userCondition','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.warning','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.elements.1.width','100'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.name','\"Content\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.uid','\"f19ac06a-dfb8-4787-b24a-c7195f287fb1\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.fieldLayouts.bb02f9c6-1558-41b3-b592-eec31d963b7f.tabs.0.userCondition','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.handle','\"matrixentrytype\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.hasTitleField','true'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.icon','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.name','\"MatrixEntryType\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.showSlugField','true'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.showStatusField','true'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.slugTranslationKeyFormat','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.slugTranslationMethod','\"site\"'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.titleFormat','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.titleTranslationKeyFormat','null'),('entryTypes.65344691-53a7-4f00-8123-3ba26be6fc47.titleTranslationMethod','\"site\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.columnSuffix','null'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.handle','\"content\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.instructions','null'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.name','\"Content\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.searchable','false'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.createButtonLabel','null'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.defaultIndexViewMode','\"cards\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.enableVersioning','false'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.entryTypes.0.__assoc__.0.0','\"uid\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.entryTypes.0.__assoc__.0.1','\"65344691-53a7-4f00-8123-3ba26be6fc47\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.entryTypes.0.__assoc__.1.0','\"group\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.entryTypes.0.__assoc__.1.1','\"General\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.includeTableView','false'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.maxEntries','null'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.minEntries','null'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.pageSize','50'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.propagationKeyFormat','null'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.propagationMethod','\"all\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.showCardsInGrid','false'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.settings.viewMode','\"cards\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.translationKeyFormat','null'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.translationMethod','\"site\"'),('fields.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8.type','\"craft\\\\fields\\\\Matrix\"'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.columnSuffix','null'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.handle','\"richText\"'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.instructions','null'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.name','\"Rich Text\"'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.searchable','false'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.availableTransforms','\"\"'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.availableVolumes','\"\"'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.characterLimit','null'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.ckeConfig','\"6bd7cd2f-01ca-45a9-b366-6e0b89c6939e\"'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.createButtonLabel','null'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.defaultTransform','null'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.expandEntryButtons','false'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.fullGraphqlData','true'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.parseEmbeds','false'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.purifierConfig','null'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.purifyHtml','true'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.showUnpermittedFiles','false'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.showUnpermittedVolumes','false'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.showWordCount','false'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.sourceEditingGroups.0','\"__ADMINS__\"'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.settings.wordLimit','null'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.translationKeyFormat','null'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.translationMethod','\"none\"'),('fields.4617df52-638d-4b48-a0de-f17d6826eb9c.type','\"craft\\\\ckeditor\\\\Field\"'),('graphql.schemas.e8005fd6-400c-4383-a595-8ada2e7b069a.isPublic','true'),('graphql.schemas.e8005fd6-400c-4383-a595-8ada2e7b069a.name','\"Public Schema\"'),('meta.__names__.02dbd1e4-b8d8-4099-bb9b-6623b0486fd8','\"Content\"'),('meta.__names__.30ecaa63-15be-4d3a-b7bf-e539bea25384','\"Test\"'),('meta.__names__.43335d9c-7d2d-4318-910c-ee5153fa616b','\"TestEntryType\"'),('meta.__names__.4617df52-638d-4b48-a0de-f17d6826eb9c','\"Rich Text\"'),('meta.__names__.65344691-53a7-4f00-8123-3ba26be6fc47','\"MatrixEntryType\"'),('meta.__names__.6bd7cd2f-01ca-45a9-b366-6e0b89c6939e','\"Simple\"'),('meta.__names__.c20ab2f6-6fda-4e2e-8720-910f2cfd5725','\"Test\"'),('meta.__names__.c7a79229-6217-43f1-924d-b5ef91222b58','\"TestChannel\"'),('meta.__names__.e8005fd6-400c-4383-a595-8ada2e7b069a','\"Public Schema\"'),('plugins.ckeditor.edition','\"standard\"'),('plugins.ckeditor.enabled','true'),('plugins.ckeditor.schemaVersion','\"3.0.0.0\"'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.defaultPlacement','\"end\"'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.enableVersioning','true'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.entryTypes.0.uid','\"43335d9c-7d2d-4318-910c-ee5153fa616b\"'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.handle','\"testchannel\"'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.maxAuthors','1'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.name','\"TestChannel\"'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.propagationMethod','\"all\"'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.siteSettings.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.enabledByDefault','true'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.siteSettings.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.hasUrls','false'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.siteSettings.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.template','null'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.siteSettings.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.uriFormat','null'),('sections.c7a79229-6217-43f1-924d-b5ef91222b58.type','\"channel\"'),('siteGroups.30ecaa63-15be-4d3a-b7bf-e539bea25384.name','\"Test\"'),('sites.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.baseUrl','\"$PRIMARY_SITE_URL\"'),('sites.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.handle','\"default\"'),('sites.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.hasUrls','true'),('sites.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.language','\"en\"'),('sites.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.name','\"Test\"'),('sites.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.primary','true'),('sites.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.siteGroup','\"30ecaa63-15be-4d3a-b7bf-e539bea25384\"'),('sites.c20ab2f6-6fda-4e2e-8720-910f2cfd5725.sortOrder','1'),('system.edition','\"solo\"'),('system.live','true'),('system.name','\"Test\"'),('system.schemaVersion','\"5.8.0.3\"'),('system.timeZone','\"America/Los_Angeles\"'),('users.allowPublicRegistration','false'),('users.defaultGroup','null'),('users.photoSubpath','null'),('users.photoVolumeUid','null'),('users.require2fa','false'),('users.requireEmailVerification','true');
/*!40000 ALTER TABLE `projectconfig` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `queue`
--

DROP TABLE IF EXISTS `queue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `queue` (
  `id` int NOT NULL AUTO_INCREMENT,
  `channel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'queue',
  `job` longblob NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `timePushed` int NOT NULL,
  `ttr` int NOT NULL,
  `delay` int NOT NULL DEFAULT '0',
  `priority` int unsigned NOT NULL DEFAULT '1024',
  `dateReserved` datetime DEFAULT NULL,
  `timeUpdated` int DEFAULT NULL,
  `progress` smallint NOT NULL DEFAULT '0',
  `progressLabel` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attempt` int DEFAULT NULL,
  `fail` tinyint(1) DEFAULT '0',
  `dateFailed` datetime DEFAULT NULL,
  `error` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `idx_cemtlusjnqiesafvlyhzsmpylqworisiwsls` (`channel`,`fail`,`timeUpdated`,`timePushed`),
  KEY `idx_uxqjkklmceayiyclqyalxpebftmiukenivpf` (`channel`,`fail`,`timeUpdated`,`delay`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `queue`
--

LOCK TABLES `queue` WRITE;
/*!40000 ALTER TABLE `queue` DISABLE KEYS */;
/*!40000 ALTER TABLE `queue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recoverycodes`
--

DROP TABLE IF EXISTS `recoverycodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recoverycodes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `recoveryCodes` text COLLATE utf8mb4_unicode_ci,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recoverycodes`
--

LOCK TABLES `recoverycodes` WRITE;
/*!40000 ALTER TABLE `recoverycodes` DISABLE KEYS */;
/*!40000 ALTER TABLE `recoverycodes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `relations`
--

DROP TABLE IF EXISTS `relations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `relations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fieldId` int NOT NULL,
  `sourceId` int NOT NULL,
  `sourceSiteId` int DEFAULT NULL,
  `targetId` int NOT NULL,
  `sortOrder` smallint unsigned DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_rpkhsgbrevhvtcodsfcqpazizgwdjbfqefgz` (`fieldId`,`sourceId`,`sourceSiteId`,`targetId`),
  KEY `idx_zmfqncvrwirsmhnxbalzcbwgrkvrekubpzob` (`sourceId`),
  KEY `idx_utybpgwexeztewuijendeubuaqferslcqgwd` (`targetId`),
  KEY `idx_bztqojajjdiweycmztykxqopczeettfkxsps` (`sourceSiteId`),
  CONSTRAINT `fk_atgnesfsejpuxyhtxvixyrhldytjyndwcoax` FOREIGN KEY (`fieldId`) REFERENCES `fields` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_gyldftlewyigghhcmsgybumexojjeyqzpbaq` FOREIGN KEY (`sourceSiteId`) REFERENCES `sites` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_jufyvsxuyjawubzrxpclujitdrbxtawbqfpz` FOREIGN KEY (`sourceId`) REFERENCES `elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `relations`
--

LOCK TABLES `relations` WRITE;
/*!40000 ALTER TABLE `relations` DISABLE KEYS */;
/*!40000 ALTER TABLE `relations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resourcepaths`
--

DROP TABLE IF EXISTS `resourcepaths`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resourcepaths` (
  `hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resourcepaths`
--

LOCK TABLES `resourcepaths` WRITE;
/*!40000 ALTER TABLE `resourcepaths` DISABLE KEYS */;
INSERT INTO `resourcepaths` VALUES ('1036c348','@craft/web/assets/axios/dist'),('204f6fa6','@craft/web/assets/selectize/dist'),('275ad584','@craft/web/assets/tailwindreset/dist'),('2c07cdee','@craft/web/assets/cp/dist'),('3632eba7','@craft/web/assets/d3/dist'),('3679147f','@craft/web/assets/updateswidget/dist'),('3b3a3726','@craft/web/assets/fieldsettings/dist'),('3d53e210','@craft/web/assets/iframeresizer/dist'),('3ef1b7a2','@craft/web/assets/theme/dist'),('4e6d540d','@craft/web/assets/garnish/dist'),('56eece41','@craft/web/assets/graphiql/dist'),('5fe317f2','@craft/web/assets/admintable/dist'),('66df631a','@craft/web/assets/fabric/dist'),('8c35611','@craft/web/assets/recententries/dist'),('91d5e276','@craft/web/assets/craftsupport/dist'),('93b135b2','@craft/web/assets/xregexp/dist'),('977b780e','@craft/web/assets/timepicker/dist'),('980988b2','@craft/web/assets/picturefill/dist'),('a1c550db','@craft/web/assets/velocity/dist'),('a4018d0e','@craft/web/assets/jquerytouchevents/dist'),('a452526c','@craft/web/assets/jquerypayment/dist'),('aec0df32','@craft/web/assets/feed/dist'),('b36424cd','@craft/web/assets/plugins/dist'),('b443e45','@craft/web/assets/conditionbuilder/dist'),('b5bd78df','@craft/web/assets/editsection/dist'),('b5e58880','@craft/web/assets/vue/dist'),('c3557b76','@craft/web/assets/htmx/dist'),('cdc532a4','@craft/web/assets/animationblocker/dist'),('d783f9f9','@craft/web/assets/dashboard/dist'),('e660bf19','@craft/web/assets/fileupload/dist'),('e97d2f6b','@craft/ckeditor/web/assets/ckeditor/dist'),('f2fcf9a4','@bower/jquery/dist'),('f81b69b2','@craft/web/assets/jqueryui/dist');
/*!40000 ALTER TABLE `resourcepaths` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `revisions`
--

DROP TABLE IF EXISTS `revisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `revisions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `canonicalId` int NOT NULL,
  `creatorId` int DEFAULT NULL,
  `num` int NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_dhisiifzofihwtviflavsijbykegjbxiclik` (`canonicalId`,`num`),
  KEY `fk_lrvvtpjcyverhneppxmeefbtplpeygaacmku` (`creatorId`),
  CONSTRAINT `fk_lrvvtpjcyverhneppxmeefbtplpeygaacmku` FOREIGN KEY (`creatorId`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_ycqdughbgbyykeaneivogrfcbnnfdvraspbb` FOREIGN KEY (`canonicalId`) REFERENCES `elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `revisions`
--

LOCK TABLES `revisions` WRITE;
/*!40000 ALTER TABLE `revisions` DISABLE KEYS */;
INSERT INTO `revisions` VALUES (1,2,1,1,''),(2,3,1,1,NULL);
/*!40000 ALTER TABLE `revisions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `searchindex`
--

DROP TABLE IF EXISTS `searchindex`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `searchindex` (
  `elementId` int NOT NULL,
  `attribute` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fieldId` int NOT NULL,
  `siteId` int NOT NULL,
  `keywords` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`elementId`,`attribute`,`fieldId`,`siteId`),
  FULLTEXT KEY `idx_nadrzyxflixrtkfajxxodzfpazjsqmuivjno` (`keywords`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `searchindex`
--

LOCK TABLES `searchindex` WRITE;
/*!40000 ALTER TABLE `searchindex` DISABLE KEYS */;
INSERT INTO `searchindex` VALUES (1,'email',0,1,' hello example com '),(1,'firstname',0,1,''),(1,'fullname',0,1,''),(1,'lastname',0,1,''),(1,'slug',0,1,''),(1,'username',0,1,' admin '),(2,'slug',0,1,' something '),(2,'title',0,1,' something '),(3,'slug',0,1,' matrix '),(3,'title',0,1,' matrix ');
/*!40000 ALTER TABLE `searchindex` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `searchindexqueue`
--

DROP TABLE IF EXISTS `searchindexqueue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `searchindexqueue` (
  `id` int NOT NULL AUTO_INCREMENT,
  `elementId` int NOT NULL,
  `siteId` int NOT NULL,
  `reserved` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_ecygjnyuntastqssibbmrvfgpjblrgstmsfa` (`elementId`,`siteId`,`reserved`),
  CONSTRAINT `fk_rxrojetyjumujxfoqagjpoyymzjzaaiyeeun` FOREIGN KEY (`elementId`) REFERENCES `elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `searchindexqueue`
--

LOCK TABLES `searchindexqueue` WRITE;
/*!40000 ALTER TABLE `searchindexqueue` DISABLE KEYS */;
/*!40000 ALTER TABLE `searchindexqueue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `searchindexqueue_fields`
--

DROP TABLE IF EXISTS `searchindexqueue_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `searchindexqueue_fields` (
  `jobId` int NOT NULL,
  `fieldHandle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`jobId`,`fieldHandle`),
  UNIQUE KEY `idx_inpnwbkgqfsjzuawyjbcmezpkacbkpdzsmbp` (`jobId`,`fieldHandle`),
  CONSTRAINT `fk_llzqxqjypmposalibuoligtdgcveehpeaeao` FOREIGN KEY (`jobId`) REFERENCES `searchindexqueue` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `searchindexqueue_fields`
--

LOCK TABLES `searchindexqueue_fields` WRITE;
/*!40000 ALTER TABLE `searchindexqueue_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `searchindexqueue_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sections`
--

DROP TABLE IF EXISTS `sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `structureId` int DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('single','channel','structure') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'channel',
  `enableVersioning` tinyint(1) NOT NULL DEFAULT '0',
  `maxAuthors` smallint unsigned DEFAULT NULL,
  `propagationMethod` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'all',
  `defaultPlacement` enum('beginning','end') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'end',
  `previewTargets` json DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_fuvjrqgiulxvlmyblqunbzgiijjveiynefib` (`handle`),
  KEY `idx_ypkhcnipuhdaibfqsqlumcxkcvpvzuawfktf` (`name`),
  KEY `idx_hivtruddzxenkggdnfxyxkkztxyytxxbrnfh` (`structureId`),
  KEY `idx_yhsoyhbkkoskujubiqmxwmvzydlwpjniuqwa` (`dateDeleted`),
  CONSTRAINT `fk_mazcrynbbgfornzqhnfjnmemgqwhakclsuwv` FOREIGN KEY (`structureId`) REFERENCES `structures` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sections`
--

LOCK TABLES `sections` WRITE;
/*!40000 ALTER TABLE `sections` DISABLE KEYS */;
INSERT INTO `sections` VALUES (1,NULL,'TestChannel','testchannel','channel',1,1,'all','end',NULL,'2025-09-19 12:21:33','2025-09-19 12:21:33',NULL,'c7a79229-6217-43f1-924d-b5ef91222b58');
/*!40000 ALTER TABLE `sections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sections_entrytypes`
--

DROP TABLE IF EXISTS `sections_entrytypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sections_entrytypes` (
  `sectionId` int NOT NULL,
  `typeId` int NOT NULL,
  `sortOrder` smallint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`sectionId`,`typeId`),
  KEY `fk_kgvihxggydzbopxtbicvlpjdqsocyivjqrmo` (`typeId`),
  CONSTRAINT `fk_kgvihxggydzbopxtbicvlpjdqsocyivjqrmo` FOREIGN KEY (`typeId`) REFERENCES `entrytypes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mqdaozxltbzqgtiphkwbakjsoaedxwxsaort` FOREIGN KEY (`sectionId`) REFERENCES `sections` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sections_entrytypes`
--

LOCK TABLES `sections_entrytypes` WRITE;
/*!40000 ALTER TABLE `sections_entrytypes` DISABLE KEYS */;
INSERT INTO `sections_entrytypes` VALUES (1,2,1,NULL,NULL,NULL);
/*!40000 ALTER TABLE `sections_entrytypes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sections_sites`
--

DROP TABLE IF EXISTS `sections_sites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sections_sites` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sectionId` int NOT NULL,
  `siteId` int NOT NULL,
  `hasUrls` tinyint(1) NOT NULL DEFAULT '1',
  `uriFormat` text COLLATE utf8mb4_unicode_ci,
  `template` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enabledByDefault` tinyint(1) NOT NULL DEFAULT '1',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_gxwadzsbwhqokwqczmmzhojmiuppnubrzzrk` (`sectionId`,`siteId`),
  KEY `idx_qvcbutkzdrlomhujsanskzvmrrjdsdxvcoap` (`siteId`),
  CONSTRAINT `fk_aivslmjtkhazxjwpihjjmzdqfxadctafxxcb` FOREIGN KEY (`siteId`) REFERENCES `sites` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_feccfwwlmertkovsgagajlwhbhtbogveubqs` FOREIGN KEY (`sectionId`) REFERENCES `sections` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sections_sites`
--

LOCK TABLES `sections_sites` WRITE;
/*!40000 ALTER TABLE `sections_sites` DISABLE KEYS */;
INSERT INTO `sections_sites` VALUES (1,1,1,0,NULL,NULL,1,'2025-09-19 12:21:33','2025-09-19 12:21:33','771c857c-d179-4870-a6e8-8d0309b89008');
/*!40000 ALTER TABLE `sections_sites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sequences`
--

DROP TABLE IF EXISTS `sequences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sequences` (
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `next` int unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sequences`
--

LOCK TABLES `sequences` WRITE;
/*!40000 ALTER TABLE `sequences` DISABLE KEYS */;
/*!40000 ALTER TABLE `sequences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `token` char(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_tmzzcybumyckztrogtuseydnzcbmgxdjxsfu` (`uid`),
  KEY `idx_kvdzrzzcsxdquylniuxobcliiyvhlsbipujc` (`token`),
  KEY `idx_fjskgjwkknfqalithxlvfnaykywtnkcrtkcd` (`dateUpdated`),
  KEY `idx_jahczcwaunhvbafzhvhglilikntcctvusvke` (`userId`),
  CONSTRAINT `fk_fstwhnvlpffzdmpmarjuaiekeacphelhkwio` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES (1,1,'mq4UIcwVfggaFVHw0LuvAsKjLZy010mAceQBUwqLwlFo1tgDxH-ln5QOJuvw_WZei2JuK_QqbaYm1t2KGn8t-fQTyDfEBXxupv2C','2025-09-19 12:19:26','2025-09-19 12:20:27','eed08eff-13ed-4fd3-ab55-7ff95b7f7697'),(2,1,'6I-vx6_eJ8Spc9wBSj_RoCBMPunXnj5FRgGrw2vbijwOxt_ZSqG5xFfmq50Lk6LbmKzdcm4mAdiieQFpDgtSXpdIkFY3VyAVg-bF','2025-09-19 12:20:27','2025-09-19 12:24:53','b9b767bc-e48a-4757-ae55-ac326cab5e75');
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shunnedmessages`
--

DROP TABLE IF EXISTS `shunnedmessages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shunnedmessages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `message` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiryDate` datetime DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_lpfaoxivqkcoslcdvkqmzfgvfffcmjxucoge` (`userId`,`message`),
  CONSTRAINT `fk_ymslezykhqmhkegxedcjnjukwosxzljzqijh` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shunnedmessages`
--

LOCK TABLES `shunnedmessages` WRITE;
/*!40000 ALTER TABLE `shunnedmessages` DISABLE KEYS */;
/*!40000 ALTER TABLE `shunnedmessages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sitegroups`
--

DROP TABLE IF EXISTS `sitegroups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sitegroups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_gvhdlsgygxjmysbjhtllpfjgtzdhqoozdbhw` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sitegroups`
--

LOCK TABLES `sitegroups` WRITE;
/*!40000 ALTER TABLE `sitegroups` DISABLE KEYS */;
INSERT INTO `sitegroups` VALUES (1,'Test','2025-09-19 12:19:03','2025-09-19 12:19:03',NULL,'30ecaa63-15be-4d3a-b7bf-e539bea25384');
/*!40000 ALTER TABLE `sitegroups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sites`
--

DROP TABLE IF EXISTS `sites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sites` (
  `id` int NOT NULL AUTO_INCREMENT,
  `groupId` int NOT NULL,
  `primary` tinyint(1) NOT NULL,
  `enabled` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'true',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `language` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hasUrls` tinyint(1) NOT NULL DEFAULT '0',
  `baseUrl` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sortOrder` smallint unsigned DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_fkvrmadywuafpjovgysfmenqjubypzooibhg` (`dateDeleted`),
  KEY `idx_wzhwxqybdxgytkktlwzszdhjzstnrapslbjd` (`handle`),
  KEY `idx_pazjeezugknzokrbevssskfgzfvmcdcxclsv` (`sortOrder`),
  KEY `fk_zgkpkdjkbhnhceybukvqeychslnwbdzcnatb` (`groupId`),
  CONSTRAINT `fk_zgkpkdjkbhnhceybukvqeychslnwbdzcnatb` FOREIGN KEY (`groupId`) REFERENCES `sitegroups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sites`
--

LOCK TABLES `sites` WRITE;
/*!40000 ALTER TABLE `sites` DISABLE KEYS */;
INSERT INTO `sites` VALUES (1,1,1,'true','Test','default','en',1,'$PRIMARY_SITE_URL',1,'2025-09-19 12:19:03','2025-09-19 12:19:03',NULL,'c20ab2f6-6fda-4e2e-8720-910f2cfd5725');
/*!40000 ALTER TABLE `sites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sso_identities`
--

DROP TABLE IF EXISTS `sso_identities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sso_identities` (
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `identityId` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` int NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  PRIMARY KEY (`provider`,`identityId`,`userId`),
  KEY `fk_weitdaueowfiqxugsllypajpcsvsjjsyoefm` (`userId`),
  CONSTRAINT `fk_weitdaueowfiqxugsllypajpcsvsjjsyoefm` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sso_identities`
--

LOCK TABLES `sso_identities` WRITE;
/*!40000 ALTER TABLE `sso_identities` DISABLE KEYS */;
/*!40000 ALTER TABLE `sso_identities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `structureelements`
--

DROP TABLE IF EXISTS `structureelements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `structureelements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `structureId` int NOT NULL,
  `elementId` int DEFAULT NULL,
  `root` int unsigned DEFAULT NULL,
  `lft` int unsigned NOT NULL,
  `rgt` int unsigned NOT NULL,
  `level` smallint unsigned NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_hlycaokcjuyfluzixsyeqvdtazjyukxctzkd` (`structureId`,`elementId`),
  KEY `idx_nqfhdbnonoblkcbqyookcguqzxajvpnkspbp` (`root`),
  KEY `idx_fdjuhtqwksdixyvxrpbdphlakzzwqsuzitfn` (`lft`),
  KEY `idx_nuouooxpdetojeginqdhinzuzuxqpyyyrrzx` (`rgt`),
  KEY `idx_iacmgohgwaexodxswaajsicrlcrvlexgxavp` (`level`),
  KEY `idx_mapemjsxfwvuvupvvrtshlgabuzjomrieazm` (`elementId`),
  CONSTRAINT `fk_lhcqwrygymbmuibgvqwcasednofofqrwhgll` FOREIGN KEY (`structureId`) REFERENCES `structures` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `structureelements`
--

LOCK TABLES `structureelements` WRITE;
/*!40000 ALTER TABLE `structureelements` DISABLE KEYS */;
/*!40000 ALTER TABLE `structureelements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `structures`
--

DROP TABLE IF EXISTS `structures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `structures` (
  `id` int NOT NULL AUTO_INCREMENT,
  `maxLevels` smallint unsigned DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_yfjywzrhvqyprgxovhklaagwhdgmetaniipb` (`dateDeleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `structures`
--

LOCK TABLES `structures` WRITE;
/*!40000 ALTER TABLE `structures` DISABLE KEYS */;
/*!40000 ALTER TABLE `structures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `systemmessages`
--

DROP TABLE IF EXISTS `systemmessages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `systemmessages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `language` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_rhvjorwhpilgejbdrzggdxxzwiddotjwpdwv` (`key`,`language`),
  KEY `idx_fyyerdbfgrxpzveivykshdtsmaxzbyeelgfe` (`language`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `systemmessages`
--

LOCK TABLES `systemmessages` WRITE;
/*!40000 ALTER TABLE `systemmessages` DISABLE KEYS */;
/*!40000 ALTER TABLE `systemmessages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `taggroups`
--

DROP TABLE IF EXISTS `taggroups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `taggroups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fieldLayoutId` int DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_ewngsuhmpqkjsphzskfyuznummfjktsxeltt` (`name`),
  KEY `idx_ynjypfsdrkyjyrpywymqizyrudssswawlxgi` (`handle`),
  KEY `idx_sidolznrejqgpitwoizdjjwvzswpyjsgqxra` (`dateDeleted`),
  KEY `fk_hqrmpcpzhntlvqqrnizzgwsmzprhcuosrmve` (`fieldLayoutId`),
  CONSTRAINT `fk_hqrmpcpzhntlvqqrnizzgwsmzprhcuosrmve` FOREIGN KEY (`fieldLayoutId`) REFERENCES `fieldlayouts` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taggroups`
--

LOCK TABLES `taggroups` WRITE;
/*!40000 ALTER TABLE `taggroups` DISABLE KEYS */;
/*!40000 ALTER TABLE `taggroups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` int NOT NULL,
  `groupId` int NOT NULL,
  `deletedWithGroup` tinyint(1) DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_hkjrdtkgotryofngjlsqkzvzluzbgaocoynf` (`groupId`),
  CONSTRAINT `fk_emabbcagvhprdjvfaqmbsrawpdxfetcaagfk` FOREIGN KEY (`groupId`) REFERENCES `taggroups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mputubiagnqfeyojnxwqpvocjsumiibmgrfm` FOREIGN KEY (`id`) REFERENCES `elements` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tokens`
--

DROP TABLE IF EXISTS `tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tokens` (
  `id` int NOT NULL AUTO_INCREMENT,
  `token` char(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `route` text COLLATE utf8mb4_unicode_ci,
  `usageLimit` tinyint unsigned DEFAULT NULL,
  `usageCount` tinyint unsigned DEFAULT NULL,
  `expiryDate` datetime NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_xjzoogwphpxqbjebwsdlwnmkvrscsatzgeuz` (`token`),
  KEY `idx_qkneyvavgvgykoiejmywwcfiqpeendrxkpmw` (`expiryDate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tokens`
--

LOCK TABLES `tokens` WRITE;
/*!40000 ALTER TABLE `tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usergroups`
--

DROP TABLE IF EXISTS `usergroups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usergroups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_ztfqxgwpxikjulogcqswkmdfinxkbgxknujp` (`handle`),
  KEY `idx_odsogmazzlxuleblqycxdhoiunugnkjcuyhr` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usergroups`
--

LOCK TABLES `usergroups` WRITE;
/*!40000 ALTER TABLE `usergroups` DISABLE KEYS */;
/*!40000 ALTER TABLE `usergroups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usergroups_users`
--

DROP TABLE IF EXISTS `usergroups_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usergroups_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `groupId` int NOT NULL,
  `userId` int NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_xamwjrnyxdbfbxdwcqlkzmixfeksaslagpiy` (`groupId`,`userId`),
  KEY `idx_whgajmxhfxipxwewlfivkvubupphfftdabim` (`userId`),
  CONSTRAINT `fk_daymkukbkskwdrnjhxqitlszqvgtfufrirsc` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_wwjdklxxxmiwibnmvjwvreeaxkcmhyhgomti` FOREIGN KEY (`groupId`) REFERENCES `usergroups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usergroups_users`
--

LOCK TABLES `usergroups_users` WRITE;
/*!40000 ALTER TABLE `usergroups_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `usergroups_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userpermissions`
--

DROP TABLE IF EXISTS `userpermissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userpermissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_vlwdoygmhqpeafnnpkvcmvcxkciaaayvjktg` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userpermissions`
--

LOCK TABLES `userpermissions` WRITE;
/*!40000 ALTER TABLE `userpermissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `userpermissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userpermissions_usergroups`
--

DROP TABLE IF EXISTS `userpermissions_usergroups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userpermissions_usergroups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `permissionId` int NOT NULL,
  `groupId` int NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_znwzewewreyxeguacpnppmtxlvxlddtoaecj` (`permissionId`,`groupId`),
  KEY `idx_gtcldroxvaagzykppoolmfovyoxndugncyxv` (`groupId`),
  CONSTRAINT `fk_fgbbanhqafvjyjkpzkztqiqfnpwxnaylphjg` FOREIGN KEY (`permissionId`) REFERENCES `userpermissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ncduavslblywstpxjlpcwoufucirjzpevvyl` FOREIGN KEY (`groupId`) REFERENCES `usergroups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userpermissions_usergroups`
--

LOCK TABLES `userpermissions_usergroups` WRITE;
/*!40000 ALTER TABLE `userpermissions_usergroups` DISABLE KEYS */;
/*!40000 ALTER TABLE `userpermissions_usergroups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userpermissions_users`
--

DROP TABLE IF EXISTS `userpermissions_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userpermissions_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `permissionId` int NOT NULL,
  `userId` int NOT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_ycajdouhwynxodadcqjyrrmqcrxgjlkoddun` (`permissionId`,`userId`),
  KEY `idx_fgfhuggwaljaddouzbzjaqxvousqfxydxccw` (`userId`),
  CONSTRAINT `fk_gpjdrrnkepywvfbuyrcmbiaqlmjbaogvmfww` FOREIGN KEY (`permissionId`) REFERENCES `userpermissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mddjdgdvxcdystuejfltlykbggjazkzleool` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userpermissions_users`
--

LOCK TABLES `userpermissions_users` WRITE;
/*!40000 ALTER TABLE `userpermissions_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `userpermissions_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userpreferences`
--

DROP TABLE IF EXISTS `userpreferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userpreferences` (
  `userId` int NOT NULL AUTO_INCREMENT,
  `preferences` json DEFAULT NULL,
  PRIMARY KEY (`userId`),
  CONSTRAINT `fk_hijwokdcjwrnrvxxnrnpfqybsdngfehapdzb` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userpreferences`
--

LOCK TABLES `userpreferences` WRITE;
/*!40000 ALTER TABLE `userpreferences` DISABLE KEYS */;
INSERT INTO `userpreferences` VALUES (1,'{\"language\": \"en\"}');
/*!40000 ALTER TABLE `userpreferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL,
  `photoId` int DEFAULT NULL,
  `affiliatedSiteId` int DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `pending` tinyint(1) NOT NULL DEFAULT '0',
  `locked` tinyint(1) NOT NULL DEFAULT '0',
  `suspended` tinyint(1) NOT NULL DEFAULT '0',
  `admin` tinyint(1) NOT NULL DEFAULT '0',
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fullName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `firstName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lastName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lastLoginDate` datetime DEFAULT NULL,
  `lastLoginAttemptIp` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invalidLoginWindowStart` datetime DEFAULT NULL,
  `invalidLoginCount` tinyint unsigned DEFAULT NULL,
  `lastInvalidLoginDate` datetime DEFAULT NULL,
  `lockoutDate` datetime DEFAULT NULL,
  `hasDashboard` tinyint(1) NOT NULL DEFAULT '0',
  `verificationCode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verificationCodeIssuedDate` datetime DEFAULT NULL,
  `unverifiedEmail` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `passwordResetRequired` tinyint(1) NOT NULL DEFAULT '0',
  `lastPasswordChangeDate` datetime DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_cdaaefydvfzylltmphkbxdrnzrczmuynvamv` (`active`),
  KEY `idx_fajywfzinvaepdquoxdrnlpwylynuhxzprxm` (`locked`),
  KEY `idx_vfsstseehwvlopnkpiffueazyqmvajptkmfa` (`pending`),
  KEY `idx_ytptrmgvjrkivetghywilirmrvpnpwjvqwoi` (`suspended`),
  KEY `idx_lrtzpjulymxnbkwjvbcegwylewlxzqgchwrw` (`verificationCode`),
  KEY `idx_rwqkvgrythfdmxgwiuvlbpaptxoqtlgostri` (`email`),
  KEY `idx_kpvimrbaatafpuzweqzmhszgjibaeiqujwls` (`username`),
  KEY `fk_kmswnpdwueovwpswvfrdeuvvpzidnzmahgnq` (`photoId`),
  KEY `fk_fntifmpjwlpjujfhppajsqotplarzckcjwqf` (`affiliatedSiteId`),
  CONSTRAINT `fk_fntifmpjwlpjujfhppajsqotplarzckcjwqf` FOREIGN KEY (`affiliatedSiteId`) REFERENCES `sites` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_idiohwhihljynrqjlnfufxorizbmaubieonf` FOREIGN KEY (`id`) REFERENCES `elements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_kmswnpdwueovwpswvfrdeuvvpzidnzmahgnq` FOREIGN KEY (`photoId`) REFERENCES `assets` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,NULL,NULL,1,0,0,0,1,'admin',NULL,NULL,NULL,'hello@example.com','$2y$13$UKo.brUqoNgrJlPpKrHiq.xzHoGaO5KQJqN/rG/7Xnmob1iTaYZBe','2025-09-19 12:20:27',NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,0,'2025-09-19 12:19:03','2025-09-19 12:19:03','2025-09-19 12:20:27');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `volumefolders`
--

DROP TABLE IF EXISTS `volumefolders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `volumefolders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `parentId` int DEFAULT NULL,
  `volumeId` int DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_rzcndmqzndgvqsbfwezfbgunmcvafkhmvmya` (`name`,`parentId`,`volumeId`),
  KEY `idx_ckwraycatbbexxzeezhoyyryeawkfrzqfvnm` (`parentId`),
  KEY `idx_plsvmgxnoqcoagsllvsyyblefweyfkybgkxq` (`volumeId`),
  CONSTRAINT `fk_fyimvnxmmufcntiojnwyalklcmcgeqmnkiql` FOREIGN KEY (`volumeId`) REFERENCES `volumes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_vxqpixddlndbkdqojpsqirabuleivkogmuro` FOREIGN KEY (`parentId`) REFERENCES `volumefolders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `volumefolders`
--

LOCK TABLES `volumefolders` WRITE;
/*!40000 ALTER TABLE `volumefolders` DISABLE KEYS */;
/*!40000 ALTER TABLE `volumefolders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `volumes`
--

DROP TABLE IF EXISTS `volumes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `volumes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fieldLayoutId` int DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `handle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fs` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subpath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transformFs` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transformSubpath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `titleTranslationMethod` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'site',
  `titleTranslationKeyFormat` text COLLATE utf8mb4_unicode_ci,
  `altTranslationMethod` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'site',
  `altTranslationKeyFormat` text COLLATE utf8mb4_unicode_ci,
  `sortOrder` smallint unsigned DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `dateDeleted` datetime DEFAULT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_lestyjtuhvtajpgfvirnofjohpyzzxaxancz` (`name`),
  KEY `idx_llaxuwvmzqtroujauwskrueafxialpthjjvh` (`handle`),
  KEY `idx_gbagerccxyvtitisbdjtcpqmtnsjoqxbezzy` (`fieldLayoutId`),
  KEY `idx_fljeowwlwgjrloapsyaqsjrqgvcsdaxlubzj` (`dateDeleted`),
  CONSTRAINT `fk_xqjndmlgxobyyitqhrwxxjxrdanioodktrtl` FOREIGN KEY (`fieldLayoutId`) REFERENCES `fieldlayouts` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `volumes`
--

LOCK TABLES `volumes` WRITE;
/*!40000 ALTER TABLE `volumes` DISABLE KEYS */;
/*!40000 ALTER TABLE `volumes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `webauthn`
--

DROP TABLE IF EXISTS `webauthn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `webauthn` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `credentialId` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `credential` text COLLATE utf8mb4_unicode_ci,
  `credentialName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dateLastUsed` datetime DEFAULT NULL,
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_thzzmbucxlgjedlwjndxhhigjcwgjcwwszdy` (`userId`),
  CONSTRAINT `fk_thzzmbucxlgjedlwjndxhhigjcwgjcwwszdy` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `webauthn`
--

LOCK TABLES `webauthn` WRITE;
/*!40000 ALTER TABLE `webauthn` DISABLE KEYS */;
/*!40000 ALTER TABLE `webauthn` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `widgets`
--

DROP TABLE IF EXISTS `widgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `widgets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sortOrder` smallint unsigned DEFAULT NULL,
  `colspan` tinyint DEFAULT NULL,
  `settings` json DEFAULT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `dateCreated` datetime NOT NULL,
  `dateUpdated` datetime NOT NULL,
  `uid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_vxbhcehzobtussmnugqophxjpnlwtqqjptkd` (`userId`),
  CONSTRAINT `fk_eaykkgodjclwutalmiqalesfnbccbjmevzui` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `widgets`
--

LOCK TABLES `widgets` WRITE;
/*!40000 ALTER TABLE `widgets` DISABLE KEYS */;
INSERT INTO `widgets` VALUES (1,1,'craft\\widgets\\RecentEntries',1,NULL,'{\"limit\": 10, \"siteId\": 1, \"section\": \"*\"}',1,'2025-09-19 12:19:26','2025-09-19 12:19:26','70c9104c-f902-4f0b-bfab-d7e33eb9493c'),(2,1,'craft\\widgets\\CraftSupport',2,NULL,'[]',1,'2025-09-19 12:19:26','2025-09-19 12:19:26','e9092f2b-5785-43f2-9335-df2ea168a705'),(3,1,'craft\\widgets\\Updates',3,NULL,'[]',1,'2025-09-19 12:19:26','2025-09-19 12:19:26','af2f2162-a496-497e-9670-a6aa5d5f7a90'),(4,1,'craft\\widgets\\Feed',4,NULL,'{\"url\": \"https://craftcms.com/news.rss\", \"limit\": 5, \"title\": \"Craft News\"}',1,'2025-09-19 12:19:26','2025-09-19 12:19:26','7a9a0263-22ac-4c28-b313-c5bde9a41af9');
/*!40000 ALTER TABLE `widgets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'craft'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-19 13:24:54
