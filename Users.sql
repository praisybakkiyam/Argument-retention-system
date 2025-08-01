CREATE TABLE `users` (
	`id` INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
	`username` VARCHAR(50) NOT NULL COLLATE 'utf16_general_ci',
	`password` VARCHAR(255) NOT NULL COLLATE 'utf16_general_ci',
	`email` VARCHAR(100) NOT NULL COLLATE 'utf16_general_ci',
	PRIMARY KEY (`id`) USING BTREE,
	UNIQUE INDEX `email` (`email`) USING BTREE
)
COLLATE='utf16_general_ci'
ENGINE=InnoDB
AUTO_INCREMENT=13
;
