USE RikkeiClinicDB;

CALL CancelAppointment(105);

DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(
    IN p_appointment_id INT
)
BEGIN
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
    AND status = 'Pending';
END //

DELIMITER ;

CALL CancelAppointment(104);

SELECT * 
FROM Appointments;