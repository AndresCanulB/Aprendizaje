
CREATE TABLE `users` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(255) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `role` VARCHAR(255) NOT NULL,
  `gender` VARCHAR(10) NOT NULL,
  `avatar` VARCHAR(255) NULL,
  `created_at` TIMESTAMP(6) NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE INDEX `username_UNIQUE` (`username` ASC) VISIBLE)
;


-- -----------------------------------------------------
-- Table `posts`
-- -----------------------------------------------------
CREATE TABLE `posts` (
  `post_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `title` VARCHAR(200) NULL DEFAULT '',
  `body` TEXT NULL DEFAULT '',
  `og_image` VARCHAR(255) NULL,
  `published` TINYINT NULL,
  `created_at` TIMESTAMP(6) NULL,
  PRIMARY KEY (`post_id`),
  INDEX `fk_posts_users_idx` (`user_id` ASC) VISIBLE,
  UNIQUE INDEX `slug_UNIQUE` (`slug` ASC) VISIBLE,
  CONSTRAINT `fk_posts_users`
    FOREIGN KEY (`user_id`)
    REFERENCES `users` (`user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
;


-- -----------------------------------------------------
-- Table `claps`
-- -----------------------------------------------------
CREATE TABLE `claps` (
  `clap_id` INT NOT NULL AUTO_INCREMENT,
  `post_id` INT NOT NULL,
  `users_user_id` INT NOT NULL,
  `counter` INT NULL DEFAULT 0,
  `created_at` TIMESTAMP(6) NULL,
  PRIMARY KEY (`clap_id`),
  INDEX `fk_claps_posts1_idx` (`post_id` ASC) VISIBLE,
  INDEX `fk_claps_users1_idx` (`users_user_id` ASC) VISIBLE,
  UNIQUE INDEX `post_id_UNIQUE` (`post_id` ASC) VISIBLE,
  UNIQUE INDEX `users_user_id_UNIQUE` (`users_user_id` ASC) VISIBLE,
  CONSTRAINT `fk_claps_posts1`
    FOREIGN KEY (`post_id`)
    REFERENCES `posts` (`post_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_claps_users1`
    FOREIGN KEY (`users_user_id`)
    REFERENCES `users` (`user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
;


-- -----------------------------------------------------
-- Table `comments`
-- -----------------------------------------------------
CREATE TABLE `comments` (
  `comment_id` INT NOT NULL AUTO_INCREMENT,
  `post_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `comment_parent_id` INT NULL,
  `content` VARCHAR(45) NULL,
  `created_at` TIMESTAMP(6) NULL,
  `status` TINYINT NULL,
  PRIMARY KEY (`comment_id`),
  INDEX `fk_comments_posts1_idx` (`post_id` ASC) VISIBLE,
  INDEX `fk_comments_users1_idx` (`user_id` ASC) VISIBLE,
  INDEX `fk_comments_comments1_idx` (`comment_parent_id` ASC) VISIBLE,
  UNIQUE INDEX `post_id_UNIQUE` (`post_id` ASC) VISIBLE,
  UNIQUE INDEX `status_UNIQUE` (`status` ASC) VISIBLE,
  CONSTRAINT `fk_comments_posts1`
    FOREIGN KEY (`post_id`)
    REFERENCES `posts` (`post_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_comments_users1`
    FOREIGN KEY (`user_id`)
    REFERENCES `users` (`user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_comments_comments1`
    FOREIGN KEY (`comment_parent_id`)
    REFERENCES `comments` (`comment_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
;


-- -----------------------------------------------------
-- Table `lists`
-- -----------------------------------------------------
CREATE TABLE `lists` (
  `list_id` INT NOT NULL AUTO_INCREMENT,
  `users_user_id` INT NOT NULL,
  `title` VARCHAR(100) NULL,
  PRIMARY KEY (`list_id`),
  INDEX `fk_lists_users1_idx` (`users_user_id` ASC) VISIBLE,
  UNIQUE INDEX `users_user_id_UNIQUE` (`users_user_id` ASC) VISIBLE,
  UNIQUE INDEX `title_UNIQUE` (`title` ASC) VISIBLE,
  CONSTRAINT `fk_lists_users1`
    FOREIGN KEY (`users_user_id`)
    REFERENCES `users` (`user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
;


-- -----------------------------------------------------
-- Table `list_entries`
-- -----------------------------------------------------
CREATE TABLE `list_entries` (
  `list_entry_id` INT NOT NULL AUTO_INCREMENT,
  `lists_list_id` INT NOT NULL,
  `post_id` INT NOT NULL,
  PRIMARY KEY (`list_entry_id`),
  INDEX `fk_list_entries_lists1_idx` (`lists_list_id` ASC) VISIBLE,
  INDEX `fk_list_entries_posts1_idx` (`post_id` ASC) VISIBLE,
  CONSTRAINT `fk_list_entries_lists1`
    FOREIGN KEY (`lists_list_id`)
    REFERENCES `lists` (`list_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_list_entries_posts1`
    FOREIGN KEY (`post_id`)
    REFERENCES `posts` (`post_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
;