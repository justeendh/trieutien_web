-- The contact form could not save messages: two columns it writes were missing and ID did not count up.
-- Run once on the live database as well (check with SHOW CREATE TABLE hd_contacts first).
ALTER TABLE hd_contacts
  MODIFY ID INT(11) NOT NULL AUTO_INCREMENT,
  ADD COLUMN CONTENT_CONTACT LONGTEXT NULL,
  ADD COLUMN DATE_PROCCESS DATETIME NULL;
