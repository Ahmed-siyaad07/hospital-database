-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 15, 2026 at 11:09 AM
-- Server version: 10.4.17-MariaDB
-- PHP Version: 8.0.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `waasuge_hospital`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `accounts_proc` (IN `accname` VARCHAR(50), IN `shirkad` VARCHAR(30), IN `haraa` DOUBLE, IN `oper` VARCHAR(40), IN `num` INT)  BEGIN

CASE 
    WHEN oper = 'select' THEN
        SELECT * FROM accounts;

    WHEN oper = 'update' THEN
        IF EXISTS(SELECT 1 FROM accounts WHERE acc_no = num) THEN
            UPDATE accounts 
            SET acc_name = accname,
                institution = shirkad,
                balance = haraa
            WHERE acc_no = num;
            SELECT 'updated successfully' AS msg;
        ELSE
            SELECT CONCAT(num, ' is not exist, so we can''t update') AS msg;
        END IF;

    WHEN oper = 'delete' THEN
        IF EXISTS(SELECT 1 FROM accounts WHERE acc_no = num) THEN
            DELETE FROM accounts WHERE acc_no = num;
            SELECT 'deleted successfully' AS msg;
        ELSE
            SELECT CONCAT(num, ' is not exist, so we can''t delete') AS msg;
        END IF;

    WHEN oper = 'insert' THEN
        IF EXISTS(
            SELECT 1 FROM accounts 
            WHERE acc_name = accname 
              AND institution = shirkad 
              AND balance = haraa
        ) THEN
            SELECT CONCAT(accname, ' already exist') AS msg;
        ELSE
            INSERT INTO accounts(acc_no, acc_name, institution, balance)
            VALUES (NULL, accname, shirkad, haraa);
            SELECT 'inserted successfully' AS msg;
        END IF;

END CASE;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `accounts_report_all` ()  BEGIN
SELECT acc_no, acc_name, institution, balance FROM accounts ORDER BY acc_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `accounts_report_single` (IN `num` INT)  BEGIN
SELECT acc_no, acc_name, institution, balance FROM accounts WHERE acc_no=num ORDER BY acc_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `accounts_view` ()  BEGIN
SELECT acc_no, acc_name, institution, balance FROM accounts;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `address_pro` (IN `degmo` VARCHAR(30), IN `xaafad` VARCHAR(30), IN `aag` VARCHAR(50), IN `oper` VARCHAR(20), IN `num` INT)  BEGIN
    CASE
        -- ================= INSERT =================
        WHEN oper = 'insert' THEN
            IF EXISTS (
                SELECT 1 
                FROM address
                WHERE district = degmo
                  AND village  = xaafad
                  AND area     = aag
            ) THEN
                SELECT 'this data already exists' AS msg;
            ELSE
                INSERT INTO address (district, village, area)
                VALUES (degmo, xaafad, aag);

                SELECT 'saved successfully' AS msg;
            END IF;

        -- ================= UPDATE =================
        WHEN oper = 'update' THEN
            IF EXISTS (
                SELECT 1 
                FROM address 
                WHERE add_no = num
            ) THEN
                UPDATE address
                SET district = degmo,
                    village  = xaafad,
                    area     = aag
                WHERE add_no = num;

                SELECT 'updated successfully' AS msg;
            ELSE
                SELECT CONCAT(num, ' is not exist, so we can''t update') AS msg;
            END IF;

        -- ================= DELETE =================
        WHEN oper = 'delete' THEN
            IF EXISTS (
                SELECT 1 
                FROM address 
                WHERE add_no = num
            ) THEN
                DELETE FROM address 
                WHERE add_no = num;

                SELECT 'deleted successfully' AS msg;
            ELSE
                SELECT CONCAT(num, ' is not exist, so we can''t delete') AS msg;
            END IF;

    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `address_report_all` ()  BEGIN
SELECT add_no, district, village, area FROM address ORDER BY add_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `address_report_singel` (IN `num` INT)  BEGIN
SELECT add_no, district, village, area FROM address WHERE add_no=num ORDER BY add_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `amount_types_proc` (IN `amount_name_sp` VARCHAR(100), IN `oper` VARCHAR(20), IN `id` INT)  BEGIN
    CASE
        WHEN oper = 'insert' THEN 
            IF EXISTS (SELECT * FROM amount_types WHERE amount_type = amount_name_sp) THEN 
                SELECT 'Already exists' AS msg;
            ELSE 
                INSERT INTO amount_types (amount_type) VALUES (amount_name_sp);
                SELECT 'Insert successful' AS msg;
            END IF;

        WHEN oper = 'update' THEN 
            IF EXISTS (SELECT * FROM amount_types WHERE am_no = id) THEN 
                UPDATE amount_types SET amount_type = amount_name_sp WHERE am_no = id;
                SELECT 'Update successful' AS msg;
            ELSE 
                SELECT CONCAT(id, ' does not exist, so we cannot update') AS msg;
            END IF;

        WHEN oper = 'delete' THEN
            IF EXISTS (SELECT * FROM amount_types WHERE am_no = id) THEN 
                DELETE FROM amount_types WHERE am_no = id;
                SELECT CONCAT(id, ' deleted successfully') AS msg;
            ELSE 
                SELECT CONCAT(id, ' does not exist, so we cannot delete') AS msg;
            END IF;
    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `amount_types_report_all` ()  BEGIN
SELECT am_no, amount_type FROM amount_types ORDER BY am_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `amount_types_report_single` (IN `num` INT)  BEGIN
SELECT am_no, amount_type FROM amount_types WHERE am_no=num ORDER BY am_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `amount_types_view` ()  BEGIN
SELECT am_no, amount_type FROM amount_types;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `blood_group_pro` (IN `p_bl_type` VARCHAR(5), IN `p_oper` VARCHAR(10), IN `p_bl_no` INT)  BEGIN

  CASE

    
    WHEN p_oper = 'insert' THEN
      IF EXISTS (
        SELECT 1 FROM blood_group
        WHERE bl_type = p_bl_type
      ) THEN
        SELECT 'Already Exist' AS msg;
      ELSE
        INSERT INTO blood_group (bl_type)
        VALUES (p_bl_type);
        SELECT 'inserted  successfully' AS msg;
      END IF;

    
    WHEN p_oper = 'update' THEN
      IF EXISTS (
        SELECT 1 FROM blood_group WHERE bl_no = p_bl_no
      ) THEN
        UPDATE blood_group
        SET bl_type = p_bl_type
        WHERE bl_no = p_bl_no;
        SELECT 'updated successfully' AS msg;
      ELSE
        SELECT CONCAT('ID ', p_bl_no, ' ma jiro') AS msg;
      END IF;

    
    WHEN p_oper = 'delete' THEN
      IF EXISTS (
        SELECT 1 FROM blood_group WHERE bl_no = p_bl_no
      ) THEN
        DELETE FROM blood_group
        WHERE bl_no = p_bl_no;
        SELECT 'delete Successfully' AS msg;
      ELSE
        SELECT CONCAT('ID ', p_bl_no, ' ma jiro') AS msg;
      END IF;

    ELSE
      SELECT 'Operation aan sax ahayn' AS msg;

  END CASE;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `blood_group_report_all` ()  BEGIN
SELECT bl_no, bl_type FROM blood_group ORDER by bl_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `blood_group_report_single` (IN `num` INT)  BEGIN
SELECT bl_no, bl_type FROM blood_group WHERE bl_no=num ORDER by bl_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `blood_group_view` ()  BEGIN
SELECT bl_no, bl_type FROM blood_group;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `charges_proc` (IN `amno` INT, IN `lacag` DECIMAL(10,2), IN `vsno` INT, IN `faahfaahin` VARCHAR(255), IN `oper` VARCHAR(10), IN `num` INT)  BEGIN

    CASE 
        WHEN oper = 'select' THEN
            SELECT * FROM charges;

        WHEN oper = 'update' THEN
            IF EXISTS (SELECT 1 FROM charges WHERE ch_no = num) THEN
                UPDATE charges
                SET am_no = amno,
                    amount = lacag,
                    vs_no = vsno,
                    description = faahfaahin
                WHERE ch_no = num;

                SELECT 'Updated successfully' AS msg;
            ELSE
                SELECT CONCAT('Charge No ', num, ' is not exist, so we can''t update') AS msg;
            END IF;

        WHEN oper = 'delete' THEN
            IF EXISTS (SELECT 1 FROM charges WHERE ch_no = num) THEN
                DELETE FROM charges 
                WHERE ch_no = num;

                SELECT 'Deleted successfully' AS msg;
            ELSE
                SELECT CONCAT('Charge No ', num, ' is not exist, so we can''t delete') AS msg;
            END IF;

        WHEN oper = 'insert' THEN
            IF EXISTS (
                SELECT 1 FROM charges 
                WHERE am_no = amno 
                  AND vs_no = vsno 
                  AND amount = lacag
            ) THEN
                SELECT 'Charge already exists' AS msg;
            ELSE
                INSERT INTO charges(ch_no, am_no, amount, vs_no, description)
                VALUES (NULL, amno, lacag, vsno, faahfaahin);

                SELECT 'Inserted successfully' AS msg;
            END IF;

    END CASE;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `charges_report_all` ()  BEGIN
SELECT ch_no, name as pateint_name, amount_type, amount, description FROM charges c
JOIN visitors v ON v.vs_no=c.vs_no
JOIN patient pt ON pt.pt_no=v.pt_no
JOIN people p ON p.p_no=pt.p_no
JOIN amount_types am ON am.am_no=c.am_no ORDER BY ch_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `charges_report_single` (IN `num` INT)  SELECT ch_no, name as pateint_name, amount_type, amount, description FROM charges c
JOIN visitors v ON v.vs_no=c.vs_no
JOIN patient pt ON pt.pt_no=v.pt_no
JOIN people p ON p.p_no=pt.p_no
JOIN amount_types am ON am.am_no=c.ch_no WHERE ch_no=num ORDER BY ch_no$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_desease_proc` (IN `ptyp` INT, IN `pdes` INT, IN `pprc` DECIMAL(10,2), IN `oper` VARCHAR(10), IN `pid` INT)  BEGIN
    CASE oper
        

        WHEN 'insert' THEN
            -- Halkan waxaan ku hubinaynaa in xogtaan hore u jirtay iyo in kale
            IF EXISTS(SELECT 1 FROM checkment_desease WHERE typ_no = ptyp AND des_no = pdes) THEN
                SELECT 'Error: Xogtaan hore ayay u jirtay (Duplicate)!' AS msg;
            ELSE
                INSERT INTO checkment_desease(typ_no, des_no, price)
                VALUES (ptyp, pdes, pprc);
                SELECT 'Inserted successfully' AS msg;
            END IF;

        WHEN 'update' THEN
            IF EXISTS(SELECT 1 FROM checkment_desease WHERE cd_no = pid) THEN
                UPDATE checkment_desease
                SET typ_no = ptyp,
                    des_no = pdes,
                    price = pprc
                WHERE cd_no = pid;
                SELECT 'Updated successfully' AS msg;
            ELSE
                SELECT 'ID does not exist, so we can''t update' AS msg;
            END IF;

        WHEN 'delete' THEN
            IF EXISTS(SELECT 1 FROM checkment_desease WHERE cd_no = pid) THEN
                DELETE FROM checkment_desease WHERE cd_no = pid;
                SELECT 'Deleted successfully' AS msg;
            ELSE
                SELECT 'Record not found' AS msg;
            END IF;

        ELSE
            SELECT 'Invalid operation!' AS msg;
    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_desease_reports_all` ()  BEGIN
SELECT cd_no, checkment_type, des_name,price FROM checkment_desease cd
JOIN checkment_type ct ON ct.typ_no=cd.typ_no
JOIN desease d ON d.des_no=cd.des_no ORDER BY cd_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_desease_reports_single` ()  BEGIN
SELECT cd_no, checkment_type, des_name, price FROM checkment_desease cd
JOIN checkment_type ct ON ct.typ_no=cd.typ_no
JOIN desease d ON d.des_no=cd.des_no ORDER BY cd_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_desease_report_all` ()  BEGIN
SELECT cd_no, checkment_type, des_name price FROM checkment_desease cd
JOIN checkment_type ct ON ct.typ_no=cd.typ_no
JOIN desease d ON d.des_no=cd.des_no ORDER BY cd_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_desease_report_single` (IN `num` INT)  BEGIN
SELECT cd_no, checkment_type, des_name price FROM checkment_desease cd
JOIN checkment_type ct ON ct.typ_no=cd.typ_no
JOIN desease d ON d.des_no=cd.des_no WHERE cd_no=num ORDER BY cd_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_desease_view` ()  BEGIN
SELECT cd_no, checkment_type, des_name, price FROM checkment_desease cd JOIN checkment_type ct ON cd.typ_no=ct.typ_no JOIN desease d ON d.des_no=cd.des_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_result_proc` (IN `check_id` INT, IN `r_state` VARCHAR(50), IN `r_desc` TEXT, IN `r_date` DATETIME, IN `oper` VARCHAR(10), IN `r_id` INT)  BEGIN
    CASE 
        WHEN oper = 'select' THEN
            -- Halkan JOIN-ka ayaa ka shaqaynaya si magacyada loo helo
            SELECT 
                cr.rc_no, 
                p.name AS patient_name, 
                cr.pc_no, 
                cr.state, 
                cr.description, 
                cr.rc_date 
            FROM checkment_result cr
            INNER JOIN patient_checkment pc ON cr.pc_no = pc.pc_no
            INNER JOIN visitors v ON pc.vs_no = v.vs_no
            INNER JOIN patient pat ON v.pt_no = pat.pt_no
            INNER JOIN people p ON pat.p_no = p.p_no
            ORDER BY cr.rc_no DESC;

    WHEN oper = 'insert' THEN

    IF EXISTS (SELECT 1 
               FROM checkment_result 
               WHERE pc_no = check_id) THEN
        
        SELECT 'Already exists' AS msg;

    ELSE
        
        INSERT INTO checkment_result (pc_no, state, description, rc_date)
        VALUES (check_id, r_state, r_desc, r_date);

        SELECT 'Natiijada waa la keydiyey' AS msg;

    END IF;


        WHEN oper = 'update' THEN
            UPDATE checkment_result 
            SET pc_no = check_id, state = r_state, description = r_desc, rc_date = r_date
            WHERE rc_no = r_id;
            SELECT 'Waa la cusboonaysiiyey' AS msg;

        WHEN oper = 'delete' THEN
            DELETE FROM checkment_result WHERE rc_no = r_id;
            SELECT 'Waa la tirtiray' AS msg;
    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_result_report_all` ()  BEGIN
SELECT rc_no, name, des_name,checkment_type, state,  price,rc_date, rc.description FROM checkment_result rc JOIN  patient_checkment pc ON rc.pc_no=pc.pc_no JOIN  visitors v ON v.vs_no=pc.vs_no JOIN patient pt ON v.pt_no=pt.pt_no JOIN people p ON p.p_no=pt.p_no JOIN checkment_desease cd ON cd.cd_no=pc.cd_no JOIN desease d on cd.des_no=d.des_no JOIN checkment_type ct ON ct.typ_no=cd.typ_no  ORDER BY rc_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_result_report_single` (IN `num` INT)  BEGIN
SELECT rc_no, name, des_name,checkment_type, state,  price,rc_date, rc.description FROM checkment_result rc JOIN  patient_checkment pc ON rc.pc_no=pc.pc_no JOIN  visitors v ON v.vs_no=pc.vs_no JOIN patient pt ON v.pt_no=pt.pt_no JOIN people p ON p.p_no=pt.p_no JOIN checkment_desease cd ON cd.cd_no=pc.cd_no JOIN desease d on cd.des_no=d.des_no JOIN checkment_type ct ON ct.typ_no=cd.typ_no WHERE rc_no=num ORDER BY rc_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_result_view` ()  BEGIN
SELECT rc_no, name, sex, tell, des_name, checkment_type,price, state,rc.description, rc_date FROM checkment_result rc JOIN patient_checkment pc ON pc.pc_no=rc.pc_no JOIN visitors v ON v.vs_no=pc.vs_no JOIN patient pt on pt.pt_no=v.pt_no JOIN people p ON p.p_no=pt.p_no JOIN checkment_desease cd ON cd.cd_no=pc.cd_no JOIN desease d ON d.des_no=cd.des_no JOIN checkment_type ct ON ct.typ_no=cd.typ_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_type_proc` (IN `p_checkment_type` VARCHAR(100), IN `oper` VARCHAR(20), IN `p_typ_no` INT)  BEGIN
    -- 1. HAWSHA INSERT (KEYDINTA)
    IF oper = 'insert' THEN
        IF EXISTS (SELECT 1 FROM checkment_type WHERE checkment_type = p_checkment_type) THEN
            SELECT 'Error: Magacaan horey ayuu u jiraa!' AS msg;
        ELSE
            INSERT INTO checkment_type (checkment_type) 
            VALUES (p_checkment_type);
            SELECT 'Guul: Si sax ah ayaa loo keydiyey' AS msg;
        END IF;

    -- 2. HAWSHA UPDATE (CUSBOONAYSIIN)
    ELSEIF oper = 'update' THEN
        IF EXISTS (SELECT 1 FROM checkment_type WHERE checkment_type = p_checkment_type AND typ_no <> p_typ_no) THEN
            SELECT 'Error: Magacaan waxaa horey u isticmaalay qof kale!' AS msg;
        ELSE
            UPDATE checkment_type 
            SET checkment_type = p_checkment_type 
            WHERE typ_no = p_typ_no;
            SELECT 'Guul: Si sax ah ayaa loo cusboonaysiiyay' AS msg;
        END IF;

    -- 3. HAWSHA DELETE (TIRTIRID)
    ELSEIF oper = 'delete' THEN
        DELETE FROM checkment_type WHERE typ_no = p_typ_no;
        SELECT 'Guul: Xogtii waa la tirtiray' AS msg;
    END IF;
    
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_type_report_all` ()  BEGIN
SELECT typ_no, checkment_type FROM checkment_type ORDER BY typ_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_type_report_single` (IN `num` INT)  BEGIN
SELECT typ_no, checkment_type FROM checkment_type WHERE typ_no=num ORDER BY typ_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `checkment_type_view` ()  BEGIN
SELECT typ_no, checkment_type FROM checkment_type;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `degree_proc` (IN `magaca_degree` VARCHAR(50), IN `faafaahin` VARCHAR(30), IN `oper` VARCHAR(40), IN `num` INT)  BEGIN

    CASE 
        WHEN oper = 'select' THEN
            SELECT * FROM degree;

        WHEN oper = 'update' THEN
            IF EXISTS(SELECT 1 FROM degree WHERE deg_no = num) THEN
                UPDATE degree 
                SET deg_name = magaca_degree,
                    description = faafaahin
                WHERE deg_no = num;
                SELECT 'updated successfully' AS msg;
            ELSE
                SELECT CONCAT(num, ' is not exist, so we can''t update') AS msg;
            END IF;

        WHEN oper = 'delete' THEN
            IF EXISTS(SELECT 1 FROM degree WHERE deg_no = num) THEN
                DELETE FROM degree WHERE deg_no = num;
                SELECT 'deleted successfully' AS msg;
            ELSE
                SELECT CONCAT(num, ' is not exist, so we can''t delete') AS msg;
            END IF;

        WHEN oper = 'insert' THEN
            IF EXISTS(
                SELECT 1 FROM degree
                WHERE deg_name = magaca_degree
                    AND description = faafaahin
            ) THEN
                SELECT CONCAT(magaca_degree, ' already exists') AS msg;
            ELSE
                INSERT INTO degree(deg_no, deg_name, description)
                VALUES (NULL, magaca_degree, faafaahin);
                SELECT 'inserted successfully' AS msg;
            END IF;

    END CASE;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `degree_reports_all` ()  BEGIN
SELECT deg_no, deg_name, description FROM degree ORDER BY deg_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `degree_reports_single` (IN `num` INT)  BEGIN
SELECT deg_no, deg_name, description FROM degree WHERE deg_no=num  ORDER BY deg_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `degree_report_all` ()  BEGIN
SELECT deg_no, deg_name description FROM degree ORDER BY deg_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `degree_view` ()  BEGIN
SELECT deg_no, deg_name, description FROM degree;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `desease_proc` (IN `magaca_desease` VARCHAR(255), IN `oper` VARCHAR(20), IN `num` INT)  BEGIN
    CASE 
        -- 1. SELECT: Soo saarista xogta
        WHEN oper = 'select' THEN
            SELECT * FROM desease ORDER BY des_no DESC;

        -- 2. INSERT: Galinta xog cusub
        WHEN oper = 'insert' THEN
            IF EXISTS (SELECT 1 FROM desease WHERE des_name = magaca_desease) THEN
                SELECT 'Cillad: Cudurkan mar hore ayaa la diiwangeliyey!' AS msg;
            ELSE
                INSERT INTO desease (des_name) VALUES (magaca_desease);
                SELECT 'Guul: Si sax ah ayaa loo keydiyey' AS msg;
            END IF;

        -- 3. UPDATE: Wax ka bedelka xogta
        WHEN oper = 'update' THEN
            IF EXISTS (SELECT 1 FROM desease WHERE des_no = num) THEN
                UPDATE desease 
                SET des_name = magaca_desease 
                WHERE des_no = num;
                SELECT 'Guul: Si sax ah ayaa loo cusboonaysiiyey' AS msg;
            ELSE
                SELECT 'Cillad: Lama helin ID-ga aad rabto inaad bedesho' AS msg;
            END IF;

        -- 4. DELETE: Tirtirista xogta
        WHEN oper = 'delete' THEN
            IF EXISTS (SELECT 1 FROM desease WHERE des_no = num) THEN
                DELETE FROM desease WHERE des_no = num;
                SELECT 'Guul: Si sax ah ayaa loo tirtiray' AS msg;
            ELSE
                SELECT 'Cillad: ID-ga lama helin' AS msg;
            END IF;
            
    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `desease_report_all` ()  BEGIN
SELECT des_no, des_name FROM desease ORDER BY des_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `desease_report_single` (IN `num` INT)  BEGIN
SELECT des_no, des_name FROM desease WHERE des_no=num ORDER BY des_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `desease_view` ()  BEGIN
SELECT des_no, des_name FROM desease;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `doctors_proc` (IN `d_salary` DECIMAL(10,2), IN `person_no` INT, IN `degree_no` INT, IN `spec_no` INT, IN `oper` VARCHAR(10), IN `d_no` INT)  BEGIN
    CASE 
        WHEN oper = 'select' THEN
            -- Halkan ayaan ku darnay d.deg_no iyo d.sp_no si PHP-gu u helo
            SELECT 
                d.doc_no, 
                d.salary, 
                p.name, 
                deg.deg_name, 
                sp.sp_name, 
                d.p_no, 
                d.deg_no,  -- <-- Tani waxay xalinaysaa undefined array key "deg_no"
                d.sp_no    -- <-- Tani waxay xalinaysaa undefined array key "sp_no"
            FROM doctors d
            LEFT JOIN people p ON d.p_no = p.p_no
            LEFT JOIN degree deg ON d.deg_no = deg.deg_no
            LEFT JOIN specilization sp ON d.sp_no = sp.sp_no
            ORDER BY d.doc_no DESC;

        WHEN oper = 'insert' THEN
            IF EXISTS(SELECT 1 FROM doctors WHERE p_no = person_no) THEN
                SELECT 'Qofkan horay ayuu u ahaa dhakhtar!' AS msg;
            ELSE
                INSERT INTO doctors(salary, p_no, deg_no, sp_no)
                VALUES (d_salary, person_no, degree_no, spec_no);
                SELECT 'Dhakhtarka si guul leh ayaa loo diwaangeliyey' AS msg;
            END IF;

        WHEN oper = 'update' THEN
            UPDATE doctors 
            SET salary = d_salary, p_no = person_no, deg_no = degree_no, sp_no = spec_no
            WHERE doc_no = d_no;
            SELECT 'updated successfully' AS msg;

        WHEN oper = 'delete' THEN
            DELETE FROM doctors WHERE doc_no = d_no;
            SELECT 'deleted successfully' AS msg;
    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `doctors_report_all` ()  BEGIN
SELECT doc_no, name as Doctor_name, sp_name, deg_name, salary FROM doctors d
JOIN people p ON p.p_no=d.p_no
JOIN specilization s ON s.sp_no=d.sp_no
JOIN degree dg ON dg.deg_no=d.deg_no ORDER BY doc_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `doctors_report_single` (IN `num` INT)  BEGIN
SELECT doc_no, name as Doctor_name, sp_name, deg_name, salary FROM doctors d
JOIN people p ON p.p_no=d.p_no
JOIN specilization s ON s.sp_no=d.sp_no
JOIN degree dg ON dg.deg_no=d.deg_no WHERE doc_no=num ORDER BY doc_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `doctors_view` ()  BEGIN
SELECT doc_no, salary, name, deg_name, sp_name FROM doctors d JOIN people p on d.p_no=p.p_no JOIN degree dg on dg.deg_no=d.deg_no JOIN specilization sp ON sp.sp_no=d.sp_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expence_charge_proc` (IN `ex` INT, IN `am` DECIMAL(10,2), IN `exdate` DATE, IN `oper` VARCHAR(20), IN `num` INT)  BEGIN

    CASE

        WHEN oper = 'insert' THEN
        
            IF EXISTS (
                SELECT 1 
                FROM expense_charge
                WHERE ex_no = ex
                  AND amount = am
                  AND ex_c_date = exdate
            ) THEN
            
                SELECT 'Already exists' AS msg;
                
            ELSE
            
                INSERT INTO expense_charge(ex_no, amount, ex_c_date)
                VALUES (ex, am, exdate);
                
                SELECT 'Inserted successfully' AS msg;
                
            END IF;

        WHEN oper = 'update' THEN
        
            IF EXISTS (
                SELECT 1 
                FROM expense_charge
                WHERE ex_c_no = num
            ) THEN
            
                UPDATE expense_charge
                SET ex_no = ex,
                    amount = am,
                    ex_c_date = exdate
                WHERE ex_c_no = num;
                
                SELECT 'Updated successfully' AS msg;
                
            ELSE
            
                SELECT CONCAT(num, ' does not exist') AS msg;
                
            END IF;

        WHEN oper = 'delete' THEN
        
            IF EXISTS (
                SELECT 1 
                FROM expense_charge
                WHERE ex_c_no = num
            ) THEN
            
                DELETE FROM expense_charge
                WHERE ex_c_no = num;
                
                SELECT 'Deleted successfully' AS msg;
                
            ELSE
            
                SELECT CONCAT(num, ' does not exist') AS msg;
                
            END IF;

        WHEN oper = 'select' THEN
        
            SELECT * FROM expense_charge;

    END CASE;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expenses_proc` (IN `oper` VARCHAR(10), IN `e_no` INT, IN `e_name` VARCHAR(200))  BEGIN
    -- 1. Inaad liiska kharashyada aragto
    IF oper = 'select' THEN
        SELECT * FROM expenses ORDER BY ex_no DESC;

    -- 2. Inaad magac kharash cusub ku darto (Sida: Internet, Kirada)
    ELSEIF oper = 'insert' THEN
        INSERT INTO expenses (name) VALUES (e_name);
        SELECT 'Nooca kharashka waa la diiwaan-geliyey' AS msg;

    -- 3. Inaad magaca kharashka wax ka bedesho
    ELSEIF oper = 'update' THEN
        UPDATE expenses SET name = e_name WHERE ex_no = e_no;
        SELECT 'Magaca kharashka waa la bedelay' AS msg;

    -- 4. Inaad tirtirto (Kaliya haddii aan horay loogu isticmaalin Charges)
    ELSEIF oper = 'delete' THEN
        DELETE FROM expenses WHERE ex_no = e_no;
        SELECT 'Waa la tirtiray' AS msg;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expenses_report_all` ()  BEGIN
SELECT ex_no, name, date FROM expenses ORDER BY ex_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expenses_report_single` (IN `num` INT)  BEGIN
SELECT ex_no, name, date FROM expenses WHERE ex_no=num ORDER BY ex_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expenses_view` ()  BEGIN

SELECT ex_no, name date FROM expenses;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expense_charge_report_all` ()  BEGIN
SELECT ex_ch_no, name as expense_name, amount, ex_c_date FROM expense_charge ex_c 
JOIN expenses e ON e.ex_no=ex_c.ex_no ORDER BY ex_ch_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expense_charge_report_single` (IN `num` INT)  BEGIN
SELECT ex_ch_no, name as expense_name, amount, ex_c_date FROM expense_charge ex_c 
JOIN expenses e ON e.ex_no=ex_c.ex_no WHERE ex_ch_no=num ORDER BY ex_ch_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expense_charge_view` ()  BEGIN
SELECT exc.ex_ch_no, name as expense, amount, ex_c_date FROM expense_charge exc JOIN expenses ex ON ex.ex_no=exc.ex_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expense_payments_proc` (IN `ch_no` INT, IN `acc_id` INT, IN `py_amount` DECIMAL(10,2), IN `py_date` DATE, IN `oper` VARCHAR(20), IN `rec_id` INT)  BEGIN

    -- ================= INSERT =================
    IF oper = 'insert' THEN

        -- Hubi haddii hore loo bixiyey
        IF EXISTS (SELECT 1 FROM expense_payment WHERE ex_ch_no = ch_no) THEN
        
            SELECT 'Already Exist - Bill-kan hore ayaa loo bixiyey' AS msg;
        
        ELSE
        
            INSERT INTO expense_payment (ex_ch_no, acc_no, amount, ex_py_date)
            VALUES (ch_no, acc_id, py_amount, py_date);

            SELECT 'Payment waa la geliyey' AS msg;
        
        END IF;


    -- ================= UPDATE =================
    ELSEIF oper = 'update' THEN

        UPDATE expense_payment
        SET ex_ch_no = ch_no,
            acc_no = acc_id,
            amount = py_amount,
            ex_py_date = py_date
        WHERE ex_py_no = rec_id;

        SELECT 'Payment waa la update gareeyey' AS msg;


    -- ================= DELETE =================
    ELSEIF oper = 'delete' THEN

        DELETE FROM expense_payment
        WHERE ex_py_no = rec_id;

        SELECT 'Payment waa la tirtiray' AS msg;


    -- ================= SELECT =================
    ELSEIF oper = 'select' THEN

        SELECT * FROM expense_payment
        ORDER BY ex_py_no DESC;

    END IF;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expense_payment_report_all` ()  BEGIN
SELECT ep.ex_py_no, name as expense, ec.amount as expence_charge_amount, ep.amount as expense_payment_amount, acc_name, ex_py_date FROM expense_payment ep JOIN expense_charge ec ON ec.ex_ch_no=ep.ex_ch_no JOIN expenses e ON e.ex_no=ec.ex_no JOIN accounts a ON a.acc_no=ep.acc_no ORDER BY ex_py_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `expense_payment_view` ()  BEGIN
SELECT ep.ex_py_no, name as expense, ec.amount as expence_charge_amount, ep.amount as expense_payment_amount, acc_name, ex_py_date FROM expense_payment ep JOIN expense_charge ec ON ec.ex_ch_no=ep.ex_ch_no JOIN expenses e ON e.ex_no=ec.ex_no JOIN accounts a ON a.acc_no=ep.acc_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `patient_checkment_proc` (IN `visit_no` INT, IN `condition_no` INT, IN `check_date` DATETIME, IN `desc_text` TEXT, IN `oper` VARCHAR(10), IN `p_check_no` INT)  BEGIN
    CASE 
        WHEN oper = 'select' THEN
            SELECT 
                pc.pc_no, 
                p.p_name AS patient_name,
                c.cd_name AS condition_name,
                pc.ck_date,
                pc.description,
                pc.vs_no,
                pc.cd_no
            FROM patient_checkment pc
            INNER JOIN visitors v ON pc.vs_no = v.vs_no
            INNER JOIN patient pat ON v.pt_no = pat.pt_no
            INNER JOIN people p ON pat.p_no = p.p_no
            INNER JOIN conditions c ON pc.cd_no = c.cd_no
            ORDER BY pc.pc_no DESC;

        WHEN oper = 'insert' THEN
            -- Hubi haddii isla booqashadaas horay loogu sameeyay isla baaritaanka
            IF EXISTS (SELECT 1 FROM patient_checkment WHERE vs_no = visit_no AND cd_no = condition_no) THEN
                SELECT 'Xogtan horay ayay u jirtay (Already Checked)!' AS msg;
            ELSE
                INSERT INTO patient_checkment(vs_no, cd_no, ck_date, description)
                VALUES (visit_no, condition_no, check_date, desc_text);
                SELECT 'Baaritaanka si guul leh ayaa loo diwaangeliyey' AS msg;
            END IF;

        WHEN oper = 'update' THEN
            UPDATE patient_checkment 
            SET vs_no = visit_no, cd_no = condition_no, ck_date = check_date, description = desc_text
            WHERE pc_no = p_check_no;
            SELECT 'Cusboonaysiintu waa guul' AS msg;

        WHEN oper = 'delete' THEN
            DELETE FROM patient_checkment WHERE pc_no = p_check_no;
            SELECT 'Waa la tirtiray' AS msg;
    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `patient_prescription_proc` (IN `visit_id` INT, IN `med_id` INT, IN `p_usage` TEXT, IN `p_desc` TEXT, IN `p_date` DATETIME, IN `oper` VARCHAR(10), IN `p_id` INT)  BEGIN
    IF oper = 'select' THEN
        -- Halkan waxaan ku xiraynaa table-ka prescription si magacu u soo baxo
        SELECT 
            pp.pp_no, 
            p.name AS patient_name, 
            pr.pr_name AS medicine_name, -- Magaca dawada ee ka imaanaya table-ka prescription
            pp.usages, 
            pp.description, 
            pp.pres_date,
            pp.vs_no,
            pp.pr_no
        FROM patient_prescription pp
        INNER JOIN visitors v ON pp.vs_no = v.vs_no
        INNER JOIN patient pat ON v.pt_no = pat.pt_no
        INNER JOIN people p ON pat.p_no = p.p_no
        INNER JOIN prescription pr ON pp.pr_no = pr.pr_no -- Kani waa table-ka aad sheegtay
        ORDER BY pp.pp_no DESC;

    ELSEIF oper = 'insert' THEN
        INSERT INTO patient_prescription (vs_no, pr_no, usages, description, pres_date)
        VALUES (visit_id, med_id, p_usage, p_desc, p_date);
        SELECT 'Dawada waa la keydiyey' AS msg;

    ELSEIF oper = 'update' THEN
        UPDATE patient_prescription 
        SET vs_no = visit_id, pr_no = med_id, usages = p_usage, description = p_desc, pres_date = p_date
        WHERE pp_no = p_id;
        SELECT 'Waa la cusboonaysiiyey' AS msg;

    ELSEIF oper = 'delete' THEN
        DELETE FROM patient_prescription WHERE pp_no = p_id;
        SELECT 'Waa la tirtiray' AS msg;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `patient_prescription_view` ()  BEGIN
SELECT pp.pp_no,p1.name as pateint_name,
p1.tell,
p1.sex,
p2.name as doctor,
sp_name,
deg_name,
pr_name,
usages,
pp.description,
pres_date FROM patient_prescription pp
JOIN visitors v ON v.vs_no=pp.vs_no 
JOIN patient p ON p.pt_no=v.pt_no 
JOIN people p1 ON p1.p_no=p.p_no 
JOIN doctors d ON d.doc_no=v.doc_no 
JOIN people p2 ON p2.p_no=d.p_no 
JOIN degree dg ON d.deg_no=dg.deg_no 
JOIN prescription pr ON pr.pr_no=pp.pr_no 
JOIN specilization sp ON sp.sp_no=d.sp_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `patient_report_all` ()  BEGIN
SELECT pt_no, name, tell, sex, bl_type FROM patient pt JOIN people p ON pt.p_no=p.p_no JOIN blood_group bl ON  bl.bl_no=pt.bl_no ORDER BY pt_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `patient_report_single` (IN `num` INT)  BEGIN
SELECT pt_no, name, tell, sex, bl_type FROM patient pt JOIN people p ON pt.p_no=p.p_no JOIN blood_group bl ON  bl.bl_no=pt.bl_no WHERE pt_no=num ORDER BY pt_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `people_proc` (IN `pname` VARCHAR(50), IN `ptell` VARCHAR(20), IN `psex` VARCHAR(10), IN `padd` INT, IN `oper` VARCHAR(20), IN `pid` INT)  BEGIN
    CASE oper

    

      
        WHEN 'insert' THEN
            IF EXISTS (
                SELECT 1 
                FROM people 
                WHERE tell = ptell
            ) THEN
                SELECT 'this person already exists' AS msg;
            ELSE
                INSERT INTO people (name, tell, sex, add_no)
                VALUES (pname, ptell, psex, padd);

                SELECT 'saved successfully' AS msg;
            END IF;

       
        WHEN 'update' THEN
            IF EXISTS (
                SELECT 1 
                FROM people 
                WHERE p_no = pid
            ) THEN
                UPDATE people
                SET name   = pname,
                    tell   = ptell,
                    sex    = psex,
                    add_no = padd
                WHERE p_no = pid;

                SELECT 'updated successfully' AS msg;
            ELSE
                SELECT 'is not exist, so we can''t update' AS msg;
            END IF;

       
        WHEN 'delete' THEN
            IF EXISTS (
                SELECT 1 
                FROM people 
                WHERE p_no = pid
            ) THEN
                DELETE FROM people 
                WHERE p_no = pid;

                SELECT 'deleted successfully' AS msg;
            ELSE
                SELECT 'record not found' AS msg;
            END IF;

        ELSE
            SELECT 'Invalid operation!' AS msg;

    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `people_report_all` ()  BEGIN
SELECT p_no, name, tell, sex, district, village FROM people p 
JOIN address a ON a.add_no=p.add_no ORDER BY p_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `people_view` ()  BEGIN
SELECT p_no, name, tell, sex, district, village, area FROM people p JOIN address a ON a.add_no=p.add_no;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `prescription_proc` (IN `p_name` VARCHAR(100), IN `p_made` VARCHAR(100), IN `p_desc` TEXT, IN `oper` VARCHAR(20), IN `p_id` INT)  BEGIN
    CASE 
        WHEN oper = 'select' THEN
            SELECT * FROM prescription ORDER BY pr_no DESC;

        WHEN oper = 'insert' THEN
            -- Hubi haddii dawadan horay u jirtay
            IF EXISTS (SELECT 1 FROM prescription WHERE pr_name = p_name) THEN
                SELECT 'Dawadan mar hore ayay diwaangashnayd!' AS msg;
            ELSE
                INSERT INTO prescription(pr_name, made_in, description)
                VALUES (p_name, p_made, p_desc);
                SELECT 'Dawada si guul leh ayaa loo diwaangeliyey' AS msg;
            END IF;

        WHEN oper = 'update' THEN
            UPDATE prescription 
            SET pr_name = p_name, made_in = p_made, description = p_desc
            WHERE pr_no = p_id;
            SELECT 'Cusboonaysiintu waa guul' AS msg;

        WHEN oper = 'delete' THEN
            DELETE FROM prescription WHERE pr_no = p_id;
            SELECT 'Waa la tirtiray' AS msg;
    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `prescription_view` ()  BEGIN
SELECT pr_no, pr_name, made_in, description FROM prescription;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `receipts_proc` (IN `ch` INT, IN `acc` INT, IN `am` DECIMAL(10,2), IN `rdate` DATE, IN `oper` VARCHAR(20), IN `num` INT)  BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Failed' AS msg;
    END;

    START TRANSACTION;

    CASE
        
    -- ================= INSERT =================
    WHEN oper = 'insert' THEN
        
        IF am <= 0 THEN
            SELECT 'Amount must be greater than 0' AS msg;
            ROLLBACK;

        ELSEIF NOT EXISTS (SELECT 1 FROM charges WHERE ch_no = ch) THEN
            SELECT CONCAT('Charge ', ch, ' does not exist') AS msg;
            ROLLBACK;

        ELSEIF NOT EXISTS (SELECT 1 FROM accounts WHERE acc_no = acc) THEN
            SELECT CONCAT('Account ', acc, ' does not exist') AS msg;
            ROLLBACK;

        ELSEIF EXISTS ( 
            SELECT 1 FROM receipts
            WHERE ch_no = ch
              AND acc_no = acc
              AND amount = am
              AND rc_date = rdate
        ) THEN
            SELECT 'This receipt already exists' AS msg;
            ROLLBACK;

        ELSE
            INSERT INTO receipts (ch_no, acc_no, amount, rc_date)
            VALUES (ch, acc, am, rdate);

            -- Update Account Balance
            UPDATE accounts
            SET balance = balance + am
            WHERE acc_no = acc;

            COMMIT;
            SELECT 'Receipt Saved Successfully' AS msg;
        END IF;


    -- ================= UPDATE =================
    WHEN oper = 'update' THEN
        
        IF NOT EXISTS (SELECT 1 FROM receipts WHERE rc_no = num) THEN
            SELECT CONCAT(num, ' does not exist, cannot update') AS msg;
            ROLLBACK;

        ELSEIF am <= 0 THEN
            SELECT 'Amount must be greater than 0' AS msg;
            ROLLBACK;

        ELSE
            UPDATE receipts
            SET ch_no = ch,
                acc_no = acc,
                amount = am,
                rc_date = rdate
            WHERE rc_no = num;

            COMMIT;
            SELECT 'Receipt Updated Successfully' AS msg;
        END IF;


    -- ================= DELETE =================
    WHEN oper = 'delete' THEN
        
        IF NOT EXISTS (SELECT 1 FROM receipts WHERE rc_no = num) THEN
            SELECT CONCAT(num, ' does not exist, cannot delete') AS msg;
            ROLLBACK;

        ELSE
            DELETE FROM receipts WHERE rc_no = num;

            COMMIT;
            SELECT 'Receipt Deleted Successfully' AS msg;
        END IF;

    END CASE;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `receipts_view` ()  BEGIN
SELECT r.rc_no, name as patient_name, amount_type,r.amount, acc.acc_name, rc_date FROM receipts r JOIN charges c ON c.ch_no=r.ch_no  JOIN amount_types a ON a.am_no=c.am_no JOIN visitors v ON v.vs_no=c.vs_no JOIN patient pt ON pt.pt_no=v.pt_no JOIN people p ON p.p_no=pt.p_no JOIN accounts acc ON acc.acc_no=r.acc_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `specilization_proc` (IN `p_name` VARCHAR(100), IN `p_desc` VARCHAR(200), IN `oper` VARCHAR(20), IN `p_id` INT)  BEGIN
    -- 1. HAWSHA INSERT (KEYDINTA)
    IF oper = 'insert' THEN
        -- Hubi haddii magacaan horey u jiray
        IF EXISTS (SELECT 1 FROM specilization WHERE sp_name = p_name) THEN
            SELECT 'Error: Takhasuskan horey ayuu u jiray!' AS msg;
        ELSE
            INSERT INTO specilization (sp_name, description) 
            VALUES (p_name, p_desc);
            SELECT 'Guul: Si sax ah ayaa loo keydiyey' AS msg;
        END IF;

    -- 2. HAWSHA UPDATE (CUSBOONAYSIIN)
    ELSEIF oper = 'update' THEN
        -- Hubi in xogta la beddelayo ay jirto
        IF EXISTS (SELECT 1 FROM specilization WHERE sp_no = p_id) THEN
            UPDATE specilization 
            SET sp_name = p_name, description = p_desc 
            WHERE sp_no = p_id;
            SELECT 'Guul: Waa la cusboonaysiiyay' AS msg;
        ELSE
            SELECT 'Error: ID-gaan lama helin!' AS msg;
        END IF;

    -- 3. HAWSHA DELETE (TIRTIRID)
    ELSEIF oper = 'delete' THEN
        IF EXISTS (SELECT 1 FROM specilization WHERE sp_no = p_id) THEN
            DELETE FROM specilization WHERE sp_no = p_id;
            SELECT 'Guul: Xogtii waa la tirtiray' AS msg;
        ELSE
            SELECT 'Error: Lama tirtiri karo, ID-ga lama helin!' AS msg;
        END IF;

    -- 4. HAWSHA SELECT (SOO BANDHIGID)
    ELSEIF oper = 'select' THEN
        SELECT sp_no, sp_name, description FROM specilization ORDER BY sp_no DESC;

    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `specilization_view` ()  BEGIN
SELECT sp_no, sp_name, description FROM specilization;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `visitors_proc` (IN `patient_no` INT, IN `doctor_no` INT, IN `visit_date` DATETIME, IN `oper` VARCHAR(10), IN `v_no` INT)  BEGIN
    CASE 
        WHEN oper = 'select' THEN
            SELECT 
                v.vs_no, 
                v.vs_date,
                p.name AS patient_name,
                doc_p.name AS doctor_name, 
                v.pt_no, 
                v.doc_no
            FROM visitors v
            INNER JOIN patient pat ON v.pt_no = pat.pt_no
            INNER JOIN people p ON pat.p_no = p.p_no
            INNER JOIN doctors d ON v.doc_no = d.doc_no
            INNER JOIN people doc_p ON d.p_no = doc_p.p_no
            ORDER BY v.vs_no DESC;

        WHEN oper = 'insert' THEN
            -- Halkan ayaan ku hubineynaa haddii isla bukaanka iyo isla maalintaas ay jiraan
            IF EXISTS (SELECT 1 FROM visitors WHERE pt_no = patient_no AND vs_date = visit_date) THEN
                SELECT 'Xogtan mar hore ayay jirtay (Already Exist)!' AS msg;
            ELSE
                INSERT INTO visitors(pt_no, doc_no, vs_date)
                VALUES (patient_no, doctor_no, visit_date);
                SELECT 'Visit success' AS msg;
            END IF;

        WHEN oper = 'update' THEN
            UPDATE visitors SET pt_no = patient_no, doc_no = doctor_no, vs_date = visit_date
            WHERE vs_no = v_no;
            SELECT 'Update success' AS msg;

        WHEN oper = 'delete' THEN
            DELETE FROM visitors WHERE vs_no = v_no;
            SELECT 'Delete success' AS msg;
    END CASE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `visitors_view` ()  BEGIN
SELECT 
    v.vs_no,
    p1.name AS patient_name,
    p1.sex,
    p1.tell,
    p2.name AS doctor_name,
    s.sp_name,
    b.bl_type,
    v.vs_date
FROM visitors v
JOIN patient pt ON pt.pt_no = v.pt_no
JOIN people p1 ON p1.p_no = pt.p_no
JOIN doctors d ON d.doc_no = v.doc_no
JOIN people p2 ON p2.p_no = d.p_no
JOIN blood_group b ON b.bl_no = pt.bl_no
JOIN specilization s ON s.sp_no = d.sp_no;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `visit_return_proc` (IN `visit_no` INT, IN `desc_text` TEXT, IN `r_date` DATETIME, IN `oper` VARCHAR(10), IN `r_no` INT)  BEGIN
    CASE 
        WHEN oper = 'select' THEN
            SELECT 
                vr.vr_no, 
                p.name AS patient_name, 
                vr.vs_no, 
                vr.description, 
                vr.vsr_date 
            FROM visit_return vr
            INNER JOIN visitors v ON vr.vs_no = v.vs_no
            INNER JOIN patient pat ON v.pt_no = pat.pt_no
            INNER JOIN people p ON pat.p_no = p.p_no
            ORDER BY vr.vr_no DESC;

        WHEN oper = 'insert' THEN
            INSERT INTO visit_return(vs_no, description, vsr_date)
            VALUES (visit_no, desc_text, r_date);
            SELECT 'Si guul leh ayaa loo keydiyey' AS msg;

        WHEN oper = 'update' THEN
            UPDATE visit_return 
            SET vs_no = visit_no, description = desc_text, vsr_date = r_date
            WHERE vr_no = r_no;
            SELECT 'Cusboonaysiintu waa guul' AS msg;

        WHEN oper = 'delete' THEN
            DELETE FROM visit_return WHERE vr_no = r_no;
            SELECT 'Waa la tirtiray' AS msg;
    END CASE;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `acc_no` int(11) NOT NULL,
  `acc_name` varchar(40) NOT NULL,
  `institution` varchar(60) NOT NULL,
  `balance` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `accounts`
--

INSERT INTO `accounts` (`acc_no`, `acc_name`, `institution`, `balance`) VALUES
(14, 'xyz', 'amal', 13),
(17, 'waasuge', 'salaaam Bank', -288),
(21, 'pharmacy', 'salaaam Bank', 0),
(22, 'pharmacy', 'salaaam Bank', 50),
(24, 'waasuge', 'amal', 77),
(26, '320707', 'Hormuud', 123),
(27, 'pharmacy', 'salaaam Bank', 123);

-- --------------------------------------------------------

--
-- Table structure for table `address`
--

CREATE TABLE `address` (
  `add_no` int(11) NOT NULL,
  `district` varchar(50) NOT NULL,
  `village` varchar(50) NOT NULL,
  `area` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `address`
--

INSERT INTO `address` (`add_no`, `district`, `village`, `area`) VALUES
(24, '', '', ''),
(19, '16', 'tableelaha jecyelka', 'intrlock'),
(16, 'boondheere', 'tableelaha jecyelka', 'intrlock'),
(7, 'boosaaso', 'Asluubta', 'xeebta'),
(9, 'calanleey', 'waaberi', 'aaga xeebta kismaayo'),
(22, 'CC', 'CC', 'CC'),
(21, 'ceel ali', 'aalow', 'guria aalow'),
(8, 'Hamar Jajab', 'Ceel Hindi', 'jaalle siyad'),
(3, 'Hodan', 'taleex', 'simad'),
(15, 'jalalaqsi ', 'waaberi', 'jaayga'),
(20, 'jalalqsi', 'tableelaha jecyelka', 'intrlock'),
(6, 'jowhar', 'horseed', 'sokor444'),
(5, 'Karaan', 'sii-sii', 'al_faraj'),
(13, 'somalia', 'madiinon', 'madiino'),
(14, 'somalia', 'madiinon', 'school xanafiii'),
(12, 'Somalia ', 'Muqdisho ', 'wadajir'),
(1, 'Wadajir', 'madiino', 'nasteexo'),
(10, 'wadajir', 'madiinon', 'nast'),
(4, 'Yaqshid', 'Suuqa Xoolaha', 'wahar-cadde');

-- --------------------------------------------------------

--
-- Table structure for table `amount_types`
--

CREATE TABLE `amount_types` (
  `am_no` int(11) NOT NULL,
  `amount_type` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `amount_types`
--

INSERT INTO `amount_types` (`am_no`, `amount_type`) VALUES
(2, 'biyo'),
(4, 'khidmad shidaal'),
(1, 'kiro'),
(3, 'koronto'),
(5, 'nmberka dr');

-- --------------------------------------------------------

--
-- Table structure for table `blood_group`
--

CREATE TABLE `blood_group` (
  `bl_no` int(11) NOT NULL,
  `bl_type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `blood_group`
--

INSERT INTO `blood_group` (`bl_no`, `bl_type`) VALUES
(1, 'A+'),
(2, 'A-'),
(7, 'AB+'),
(3, 'B+'),
(4, 'B-'),
(5, 'O+'),
(6, 'O-');

-- --------------------------------------------------------

--
-- Table structure for table `charges`
--

CREATE TABLE `charges` (
  `ch_no` int(11) NOT NULL,
  `am_no` int(11) NOT NULL,
  `amount` decimal(10,0) NOT NULL,
  `vs_no` int(11) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `charges`
--

INSERT INTO `charges` (`ch_no`, `am_no`, `amount`, `vs_no`, `description`) VALUES
(1, 5, '10', 6, 'lacagta Dhaqtarka');

-- --------------------------------------------------------

--
-- Table structure for table `checkment_desease`
--

CREATE TABLE `checkment_desease` (
  `cd_no` int(11) NOT NULL,
  `typ_no` int(11) NOT NULL,
  `des_no` int(11) NOT NULL,
  `price` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `checkment_desease`
--

INSERT INTO `checkment_desease` (`cd_no`, `typ_no`, `des_no`, `price`) VALUES
(1, 2, 5, 50),
(2, 15, 5, 6),
(4, 2, 4, 90),
(7, 16, 1, 100),
(8, 15, 4, 34);

-- --------------------------------------------------------

--
-- Table structure for table `checkment_result`
--

CREATE TABLE `checkment_result` (
  `rc_no` int(11) NOT NULL,
  `pc_no` int(11) NOT NULL,
  `state` enum('Positive','Negative','Pending') NOT NULL,
  `description` text DEFAULT NULL,
  `rc_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `checkment_result`
--

INSERT INTO `checkment_result` (`rc_no`, `pc_no`, `state`, `description`, `rc_date`) VALUES
(1, 1, 'Positive', 'waa lagaa helay cudurkaas', '2025-12-09 08:01:33'),
(2, 4, '', 'null', '2026-02-02 00:00:00'),
(6, 2, 'Negative', 'waxba lagaama helin Alx', '2026-02-02 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `checkment_type`
--

CREATE TABLE `checkment_type` (
  `typ_no` int(11) NOT NULL,
  `checkment_type` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `checkment_type`
--

INSERT INTO `checkment_type` (`typ_no`, `checkment_type`) VALUES
(16, 'ct_sacanf'),
(2, 'ultrasound'),
(15, 'X-Ray');

-- --------------------------------------------------------

--
-- Table structure for table `degree`
--

CREATE TABLE `degree` (
  `deg_no` int(11) NOT NULL,
  `deg_name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `degree`
--

INSERT INTO `degree` (`deg_no`, `deg_name`, `description`) VALUES
(1, 'Bachelor', 'Undergraduate degree'),
(2, 'Master', 'Postgraduate degree'),
(3, 'PhD', 'Doctoral degree'),
(4, 'Diploma', 'Short-term academic qualification'),
(5, 'Certificate', 'Basic professional qualification'),
(7, 'secondary_level', 'shahha');

-- --------------------------------------------------------

--
-- Table structure for table `desease`
--

CREATE TABLE `desease` (
  `des_no` int(11) NOT NULL,
  `des_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `desease`
--

INSERT INTO `desease` (`des_no`, `des_name`) VALUES
(5, 'Asthma'),
(3, 'Diabeteses'),
(4, 'Hypertension'),
(1, 'Malaria'),
(7, 'qargab'),
(2, 'Typhoid');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `doc_no` int(11) NOT NULL,
  `salary` double NOT NULL,
  `p_no` int(11) NOT NULL,
  `deg_no` int(11) NOT NULL,
  `sp_no` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`doc_no`, `salary`, `p_no`, `deg_no`, `sp_no`) VALUES
(1, 1000, 139, 3, 3),
(2, 123, 10, 2, 3),
(3, 122, 12, 5, 2),
(5, 100, 140, 3, 2),
(6, 100, 14, 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `ex_no` int(11) NOT NULL,
  `name` varchar(40) NOT NULL,
  `date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`ex_no`, `name`, `date`) VALUES
(2, 'biyo', '2026-01-05'),
(3, 'kiro', '2026-01-04');

-- --------------------------------------------------------

--
-- Table structure for table `expense_charge`
--

CREATE TABLE `expense_charge` (
  `ex_ch_no` int(11) NOT NULL,
  `ex_no` int(11) NOT NULL,
  `amount` decimal(10,0) NOT NULL,
  `ex_c_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `expense_charge`
--

INSERT INTO `expense_charge` (`ex_ch_no`, `ex_no`, `amount`, `ex_c_date`) VALUES
(3, 2, '100', '2025-12-24'),
(4, 3, '190', '2026-02-02');

-- --------------------------------------------------------

--
-- Table structure for table `expense_payment`
--

CREATE TABLE `expense_payment` (
  `ex_py_no` int(11) NOT NULL,
  `ex_ch_no` int(11) NOT NULL,
  `acc_no` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `ex_py_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `expense_payment`
--

INSERT INTO `expense_payment` (`ex_py_no`, `ex_ch_no`, `acc_no`, `amount`, `ex_py_date`) VALUES
(1, 3, 17, '50.00', '2025-12-28'),
(2, 3, 17, '150.00', '0000-00-00'),
(4, 3, 17, '150.00', '2026-03-09'),
(5, 3, 22, '50.00', '2026-03-02'),
(9, 4, 26, '10.00', '2026-03-02');

-- --------------------------------------------------------

--
-- Table structure for table `patient`
--

CREATE TABLE `patient` (
  `pt_no` int(11) NOT NULL,
  `birth_date` date NOT NULL,
  `p_no` int(11) NOT NULL,
  `bl_no` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `patient`
--

INSERT INTO `patient` (`pt_no`, `birth_date`, `p_no`, `bl_no`) VALUES
(1, '2025-12-16', 12, 7),
(2, '2026-01-10', 16, 1),
(4, '2000-01-20', 17, 4),
(5, '2025-12-27', 140, 1);

-- --------------------------------------------------------

--
-- Table structure for table `patient_checkment`
--

CREATE TABLE `patient_checkment` (
  `pc_no` int(11) NOT NULL,
  `vs_no` int(11) NOT NULL,
  `cd_no` int(11) NOT NULL,
  `ck_date` datetime NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `patient_checkment`
--

INSERT INTO `patient_checkment` (`pc_no`, `vs_no`, `cd_no`, `ck_date`, `description`) VALUES
(1, 1, 1, '2025-12-17 19:20:30', 'waa lagu checkment gareyey'),
(2, 1, 2, '0000-00-00 00:00:00', 'fvcf'),
(4, 6, 2, '2026-02-12 00:00:00', 'null');

-- --------------------------------------------------------

--
-- Table structure for table `patient_prescription`
--

CREATE TABLE `patient_prescription` (
  `pp_no` int(11) NOT NULL,
  `vs_no` int(11) NOT NULL,
  `pr_no` int(11) NOT NULL,
  `usages` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `pres_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `patient_prescription`
--

INSERT INTO `patient_prescription` (`pp_no`, `vs_no`, `pr_no`, `usages`, `description`, `pres_date`) VALUES
(1, 1, 1, 'waxaa loo isticmaalaa malaria', 'dawadaan xididka ka qaado', '2025-12-10 13:33:53'),
(3, 6, 1, 'null', 'null', '2026-02-02 00:00:00'),
(4, 6, 1, 'null', 'null', '2026-02-02 00:00:00'),
(5, 1, 1, '2 waqti cun', 'afka ka qaado', '2026-02-02 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `people`
--

CREATE TABLE `people` (
  `p_no` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `tell` varchar(60) NOT NULL,
  `sex` enum('female','male') DEFAULT 'male',
  `add_no` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `people`
--

INSERT INTO `people` (`p_no`, `name`, `tell`, `sex`, `add_no`) VALUES
(10, 'muntaz', '615581926', 'female', 1),
(12, 'Abdisalaam Abdulle', '61626367', 'male', 10),
(13, 'Abdiweli mukhtaar ', '617329881', '', 12),
(14, 'xaliima siyaad', '616520062', '', 15),
(15, 'cumar ali', '612088888', 'male', 16),
(16, 'Ahmed', '616320707', 'male', 3),
(17, 'SHAMSO CUMAR SIYAAD', '616911223', 'female', 4),
(139, 'Saara hussein', '612458756', 'female', 3),
(140, 'faarax hassan', '61984478', 'male', 4),
(141, 'GABXEY', '57767', 'male', 14),
(142, 'mohamed Omar', '4335785', 'male', 4),
(143, 'fooley', '616920282', 'male', 7),
(144, 'Amiin', '43355', 'male', 9),
(145, 'CALAS DUQOW', '612947128', 'male', 4);

-- --------------------------------------------------------

--
-- Table structure for table `prescription`
--

CREATE TABLE `prescription` (
  `pr_no` int(11) NOT NULL,
  `pr_name` varchar(50) NOT NULL,
  `made_in` varchar(78) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `prescription`
--

INSERT INTO `prescription` (`pr_no`, `pr_name`, `made_in`, `description`) VALUES
(1, 'parastemol', 'somalia', 'waxaa loo isticmaalaa madax-xanuunn'),
(2, 'q', 'a', 'a'),
(3, '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `privilage`
--

CREATE TABLE `privilage` (
  `prv_no` int(11) NOT NULL,
  `prv_name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `receipts`
--

CREATE TABLE `receipts` (
  `rc_no` int(11) NOT NULL,
  `ch_no` int(11) DEFAULT NULL,
  `acc_no` int(11) NOT NULL,
  `amount` double NOT NULL,
  `rc_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `receipts`
--

INSERT INTO `receipts` (`rc_no`, `ch_no`, `acc_no`, `amount`, `rc_date`) VALUES
(1, 1, 17, 10, '2026-02-02');

-- --------------------------------------------------------

--
-- Table structure for table `salary_charges`
--

CREATE TABLE `salary_charges` (
  `sc_no` int(11) NOT NULL,
  `p_no` int(11) NOT NULL,
  `amount` decimal(10,0) NOT NULL,
  `sc_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `salary_payment`
--

CREATE TABLE `salary_payment` (
  `sal_p_no` int(11) NOT NULL,
  `sc_no` int(11) NOT NULL,
  `sal_p_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `specilization`
--

CREATE TABLE `specilization` (
  `sp_no` int(11) NOT NULL,
  `sp_name` varchar(69) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `specilization`
--

INSERT INTO `specilization` (`sp_no`, `sp_name`, `description`) VALUES
(1, 'general surgery', 'Focuses on surgical procedures on organs.'),
(2, 'Cardiology', 'Deals with disorders of the heart and blood vessel...'),
(3, 'Neurology', 'Treats diseases of the nervous system.'),
(5, 'a', 'a');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `us_no` int(11) NOT NULL,
  `p_no` int(11) NOT NULL,
  `user_name` varchar(50) DEFAULT NULL,
  `pass` varchar(40) NOT NULL,
  `email` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`us_no`, `p_no`, `user_name`, `pass`, `email`) VALUES
(1, 16, 'Ahmed', '123', 'axmedsiyaad07@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `users_privilage`
--

CREATE TABLE `users_privilage` (
  `up_no` int(11) NOT NULL,
  `prv_no` int(11) NOT NULL,
  `us_no` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `visitors`
--

CREATE TABLE `visitors` (
  `vs_no` int(11) NOT NULL,
  `pt_no` int(11) NOT NULL,
  `doc_no` int(11) NOT NULL,
  `vs_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `visitors`
--

INSERT INTO `visitors` (`vs_no`, `pt_no`, `doc_no`, `vs_date`) VALUES
(1, 1, 1, '2025-12-16 14:18:00'),
(6, 2, 1, '2025-12-25 15:10:00'),
(25, 4, 1, '2025-12-25 17:59:00'),
(27, 2, 1, '2026-02-02 00:00:00'),
(28, 1, 3, '2026-03-02 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `visit_return`
--

CREATE TABLE `visit_return` (
  `vr_no` int(11) NOT NULL,
  `vs_no` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `vsr_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `visit_return`
--

INSERT INTO `visit_return` (`vr_no`, `vs_no`, `description`, `vsr_date`) VALUES
(1, 1, 'soo noqo isbuuc kadib', '2025-12-17 21:00:56'),
(3, 6, '2 maalin kadib imaaw', '2025-12-26 11:44:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`acc_no`),
  ADD KEY `index_acc` (`acc_name`);

--
-- Indexes for table `address`
--
ALTER TABLE `address`
  ADD PRIMARY KEY (`add_no`),
  ADD KEY `index_add` (`district`,`village`,`area`);

--
-- Indexes for table `amount_types`
--
ALTER TABLE `amount_types`
  ADD PRIMARY KEY (`am_no`),
  ADD KEY `index_am` (`amount_type`);

--
-- Indexes for table `blood_group`
--
ALTER TABLE `blood_group`
  ADD PRIMARY KEY (`bl_no`),
  ADD KEY `index_bl` (`bl_type`);

--
-- Indexes for table `charges`
--
ALTER TABLE `charges`
  ADD PRIMARY KEY (`ch_no`),
  ADD KEY `cons_fk1_am` (`am_no`),
  ADD KEY `cons_fk2_vs` (`vs_no`);

--
-- Indexes for table `checkment_desease`
--
ALTER TABLE `checkment_desease`
  ADD PRIMARY KEY (`cd_no`),
  ADD KEY `index_cd` (`des_no`),
  ADD KEY `cons_fk2_typo` (`typ_no`);

--
-- Indexes for table `checkment_result`
--
ALTER TABLE `checkment_result`
  ADD PRIMARY KEY (`rc_no`),
  ADD KEY `cons_fk1_pc` (`pc_no`);

--
-- Indexes for table `checkment_type`
--
ALTER TABLE `checkment_type`
  ADD PRIMARY KEY (`typ_no`),
  ADD KEY `index_type` (`checkment_type`);

--
-- Indexes for table `degree`
--
ALTER TABLE `degree`
  ADD PRIMARY KEY (`deg_no`),
  ADD KEY `index_deg` (`deg_name`);

--
-- Indexes for table `desease`
--
ALTER TABLE `desease`
  ADD PRIMARY KEY (`des_no`),
  ADD KEY `index_des` (`des_name`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`doc_no`),
  ADD KEY `index_p_no` (`p_no`),
  ADD KEY `cons_fk2_spec` (`sp_no`),
  ADD KEY `cons_fk3_degree` (`deg_no`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`ex_no`),
  ADD KEY `index_ex` (`name`);

--
-- Indexes for table `expense_charge`
--
ALTER TABLE `expense_charge`
  ADD PRIMARY KEY (`ex_ch_no`),
  ADD KEY `cons_fk_ex` (`ex_no`);

--
-- Indexes for table `expense_payment`
--
ALTER TABLE `expense_payment`
  ADD PRIMARY KEY (`ex_py_no`),
  ADD KEY `cons_fk_ex_ch` (`ex_ch_no`),
  ADD KEY `cons_fk_acc` (`acc_no`);

--
-- Indexes for table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`pt_no`),
  ADD KEY `index_p_no` (`p_no`),
  ADD KEY `cons_fk2_blood` (`bl_no`);

--
-- Indexes for table `patient_checkment`
--
ALTER TABLE `patient_checkment`
  ADD PRIMARY KEY (`pc_no`),
  ADD KEY `index_pc` (`ck_date`),
  ADD KEY `cons_fk1_vs` (`vs_no`),
  ADD KEY `cons_fk2_cd` (`cd_no`);

--
-- Indexes for table `patient_prescription`
--
ALTER TABLE `patient_prescription`
  ADD PRIMARY KEY (`pp_no`),
  ADD KEY `index_rc` (`vs_no`),
  ADD KEY `cons_fk2_pr` (`pr_no`);

--
-- Indexes for table `people`
--
ALTER TABLE `people`
  ADD PRIMARY KEY (`p_no`),
  ADD KEY `index_p_no` (`name`),
  ADD KEY `cons_fk_add` (`add_no`);

--
-- Indexes for table `prescription`
--
ALTER TABLE `prescription`
  ADD PRIMARY KEY (`pr_no`),
  ADD KEY `index_pr` (`pr_name`);

--
-- Indexes for table `privilage`
--
ALTER TABLE `privilage`
  ADD PRIMARY KEY (`prv_no`),
  ADD KEY `index_prv` (`prv_name`);

--
-- Indexes for table `receipts`
--
ALTER TABLE `receipts`
  ADD PRIMARY KEY (`rc_no`),
  ADD KEY `fk_rc_account` (`acc_no`),
  ADD KEY `fk_receipt_charge` (`ch_no`);

--
-- Indexes for table `salary_charges`
--
ALTER TABLE `salary_charges`
  ADD PRIMARY KEY (`sc_no`),
  ADD KEY `cons_fk_p` (`p_no`);

--
-- Indexes for table `salary_payment`
--
ALTER TABLE `salary_payment`
  ADD PRIMARY KEY (`sal_p_no`),
  ADD KEY `cons_fk_sc` (`sc_no`);

--
-- Indexes for table `specilization`
--
ALTER TABLE `specilization`
  ADD PRIMARY KEY (`sp_no`),
  ADD KEY `index_sp` (`sp_name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`us_no`),
  ADD KEY `index_us` (`user_name`),
  ADD KEY `cons_fk1_peopl` (`p_no`);

--
-- Indexes for table `users_privilage`
--
ALTER TABLE `users_privilage`
  ADD PRIMARY KEY (`up_no`),
  ADD KEY `index_us` (`us_no`),
  ADD KEY `cons_fk1_prv` (`prv_no`);

--
-- Indexes for table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`vs_no`),
  ADD KEY `index_vs` (`vs_no`),
  ADD KEY `cons_fk1_pat` (`pt_no`),
  ADD KEY `cons_fk2_doc` (`doc_no`);

--
-- Indexes for table `visit_return`
--
ALTER TABLE `visit_return`
  ADD PRIMARY KEY (`vr_no`),
  ADD KEY `index_vr` (`vs_no`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `acc_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `address`
--
ALTER TABLE `address`
  MODIFY `add_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `amount_types`
--
ALTER TABLE `amount_types`
  MODIFY `am_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `blood_group`
--
ALTER TABLE `blood_group`
  MODIFY `bl_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `charges`
--
ALTER TABLE `charges`
  MODIFY `ch_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `checkment_desease`
--
ALTER TABLE `checkment_desease`
  MODIFY `cd_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `checkment_result`
--
ALTER TABLE `checkment_result`
  MODIFY `rc_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `checkment_type`
--
ALTER TABLE `checkment_type`
  MODIFY `typ_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `degree`
--
ALTER TABLE `degree`
  MODIFY `deg_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `desease`
--
ALTER TABLE `desease`
  MODIFY `des_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `doc_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `ex_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `expense_charge`
--
ALTER TABLE `expense_charge`
  MODIFY `ex_ch_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `expense_payment`
--
ALTER TABLE `expense_payment`
  MODIFY `ex_py_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `patient`
--
ALTER TABLE `patient`
  MODIFY `pt_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `patient_checkment`
--
ALTER TABLE `patient_checkment`
  MODIFY `pc_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `patient_prescription`
--
ALTER TABLE `patient_prescription`
  MODIFY `pp_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `people`
--
ALTER TABLE `people`
  MODIFY `p_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=146;

--
-- AUTO_INCREMENT for table `prescription`
--
ALTER TABLE `prescription`
  MODIFY `pr_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `privilage`
--
ALTER TABLE `privilage`
  MODIFY `prv_no` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `receipts`
--
ALTER TABLE `receipts`
  MODIFY `rc_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `salary_charges`
--
ALTER TABLE `salary_charges`
  MODIFY `sc_no` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `salary_payment`
--
ALTER TABLE `salary_payment`
  MODIFY `sal_p_no` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `specilization`
--
ALTER TABLE `specilization`
  MODIFY `sp_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `us_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users_privilage`
--
ALTER TABLE `users_privilage`
  MODIFY `up_no` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `vs_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `visit_return`
--
ALTER TABLE `visit_return`
  MODIFY `vr_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `charges`
--
ALTER TABLE `charges`
  ADD CONSTRAINT `cons_fk1_am` FOREIGN KEY (`am_no`) REFERENCES `amount_types` (`am_no`),
  ADD CONSTRAINT `cons_fk2_vs` FOREIGN KEY (`vs_no`) REFERENCES `visitors` (`vs_no`);

--
-- Constraints for table `checkment_desease`
--
ALTER TABLE `checkment_desease`
  ADD CONSTRAINT `cons_fk1_desease` FOREIGN KEY (`des_no`) REFERENCES `desease` (`des_no`),
  ADD CONSTRAINT `cons_fk2_typo` FOREIGN KEY (`typ_no`) REFERENCES `checkment_type` (`typ_no`);

--
-- Constraints for table `checkment_result`
--
ALTER TABLE `checkment_result`
  ADD CONSTRAINT `cons_fk1_pc` FOREIGN KEY (`pc_no`) REFERENCES `patient_checkment` (`pc_no`);

--
-- Constraints for table `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `cons_fk1_p` FOREIGN KEY (`p_no`) REFERENCES `people` (`p_no`),
  ADD CONSTRAINT `cons_fk2_spec` FOREIGN KEY (`sp_no`) REFERENCES `specilization` (`sp_no`),
  ADD CONSTRAINT `cons_fk3_degree` FOREIGN KEY (`deg_no`) REFERENCES `degree` (`deg_no`);

--
-- Constraints for table `expense_charge`
--
ALTER TABLE `expense_charge`
  ADD CONSTRAINT `cons_fk_ex` FOREIGN KEY (`ex_no`) REFERENCES `expenses` (`ex_no`);

--
-- Constraints for table `expense_payment`
--
ALTER TABLE `expense_payment`
  ADD CONSTRAINT `cons_fk_acc` FOREIGN KEY (`acc_no`) REFERENCES `accounts` (`acc_no`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cons_fk_ex_ch` FOREIGN KEY (`ex_ch_no`) REFERENCES `expense_charge` (`ex_ch_no`);

--
-- Constraints for table `patient`
--
ALTER TABLE `patient`
  ADD CONSTRAINT `cons_fk1_people` FOREIGN KEY (`p_no`) REFERENCES `people` (`p_no`),
  ADD CONSTRAINT `cons_fk2_blood` FOREIGN KEY (`bl_no`) REFERENCES `blood_group` (`bl_no`);

--
-- Constraints for table `patient_checkment`
--
ALTER TABLE `patient_checkment`
  ADD CONSTRAINT `cons_fk1_vs` FOREIGN KEY (`vs_no`) REFERENCES `visitors` (`vs_no`),
  ADD CONSTRAINT `cons_fk2_cd` FOREIGN KEY (`cd_no`) REFERENCES `checkment_desease` (`cd_no`);

--
-- Constraints for table `patient_prescription`
--
ALTER TABLE `patient_prescription`
  ADD CONSTRAINT `cons_fk1_visitors` FOREIGN KEY (`vs_no`) REFERENCES `visitors` (`vs_no`),
  ADD CONSTRAINT `cons_fk2_pr` FOREIGN KEY (`pr_no`) REFERENCES `prescription` (`pr_no`);

--
-- Constraints for table `people`
--
ALTER TABLE `people`
  ADD CONSTRAINT `cons_fk_add` FOREIGN KEY (`add_no`) REFERENCES `address` (`add_no`);

--
-- Constraints for table `receipts`
--
ALTER TABLE `receipts`
  ADD CONSTRAINT `fk_rc_account` FOREIGN KEY (`acc_no`) REFERENCES `accounts` (`acc_no`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_receipt_charge` FOREIGN KEY (`ch_no`) REFERENCES `charges` (`ch_no`);

--
-- Constraints for table `salary_charges`
--
ALTER TABLE `salary_charges`
  ADD CONSTRAINT `cons_fk_p` FOREIGN KEY (`p_no`) REFERENCES `people` (`p_no`);

--
-- Constraints for table `salary_payment`
--
ALTER TABLE `salary_payment`
  ADD CONSTRAINT `cons_fk_sc` FOREIGN KEY (`sc_no`) REFERENCES `salary_charges` (`sc_no`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `cons_fk1_peopl` FOREIGN KEY (`p_no`) REFERENCES `people` (`p_no`);

--
-- Constraints for table `users_privilage`
--
ALTER TABLE `users_privilage`
  ADD CONSTRAINT `cons_fk1_prv` FOREIGN KEY (`prv_no`) REFERENCES `privilage` (`prv_no`),
  ADD CONSTRAINT `cons_fk2_user` FOREIGN KEY (`us_no`) REFERENCES `users` (`us_no`);

--
-- Constraints for table `visitors`
--
ALTER TABLE `visitors`
  ADD CONSTRAINT `cons_fk1_pat` FOREIGN KEY (`pt_no`) REFERENCES `patient` (`pt_no`),
  ADD CONSTRAINT `cons_fk2_doc` FOREIGN KEY (`doc_no`) REFERENCES `doctors` (`doc_no`);

--
-- Constraints for table `visit_return`
--
ALTER TABLE `visit_return`
  ADD CONSTRAINT `cons_fk1_visitor` FOREIGN KEY (`vs_no`) REFERENCES `visitors` (`vs_no`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
