CREATE TABLE IF NOT EXISTS `sas_app_user` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(191) NOT NULL,
  `email` VARCHAR(191) NOT NULL,
  `password` VARCHAR(191) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  UNIQUE INDEX `sas_app_user_email_key`(`email`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `sas_app_business_type` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(191) NOT NULL,
  UNIQUE INDEX `sas_app_business_type_name_key`(`name`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `sas_app_business` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(191) NOT NULL,
  `gstNumber` VARCHAR(191) NULL,
  `businessTypeId` INT NOT NULL,
  `ownerId` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `sas_app_business_businessTypeId_idx`(`businessTypeId`),
  INDEX `sas_app_business_ownerId_idx`(`ownerId`),
  CONSTRAINT `sas_app_business_businessTypeId_fkey` FOREIGN KEY (`businessTypeId`) REFERENCES `sas_app_business_type`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `sas_app_business_ownerId_fkey` FOREIGN KEY (`ownerId`) REFERENCES `sas_app_user`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
