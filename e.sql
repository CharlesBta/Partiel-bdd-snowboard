DELIMITER $$
CREATE TRIGGER `check_note_value` BEFORE INSERT ON `note`
FOR EACH ROW
BEGIN
    IF NEW.valeur < 0 OR NEW.valeur > 100 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La valeur de la note doit être comprise entre 0 et 10.';
    END IF;
END $$
DELIMITER ;