create database hospital;
use hospital;

create table Patients (
    Patient_ID char(5) primary key,
    Full_Name varchar(100) not null,
    Admission_Time datetime default current_timestamp
);

create table Vitals_Logs (
    Log_ID int AUTO_INCREMENT primary key,
    Patient_ID char(5),
    Heart_Rate int check (Heart_Rate > 0),
    Blood_Pressure varchar(20),
    Record_Time datetime default current_timestamp,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

INSERT INTO Patients (Patient_ID, Full_Name, Admission_Time) VALUES
('BN001', 'Nguyễn Văn A', '2023-10-01 08:00:00'),
('BN002', 'Trần Thị B', '2023-10-01 08:30:00'),
('BN003', 'Lê Văn C', '2023-10-01 09:00:00'),
('BN004', 'Phạm Minh D', '2023-10-01 09:15:00'),
('BN005', 'Hoàng Lan E', '2023-10-01 09:45:00'),
('BN006', 'Đỗ Hùng F', '2023-10-01 10:00:00'),
('BN007', 'Bùi Mai G', '2023-10-01 10:30:00'),
('BN008', 'Ngô Quang H', '2023-10-01 11:00:00'),
('BN009', 'Lý Phương I', '2023-10-01 11:15:00'),
('BN010', 'Vũ Văn K', '2023-10-01 11:30:00'),
('BN011', 'Nguyễn Thị L', '2023-10-01 12:00:00'),
('BN012', 'Trần Văn M', '2023-10-01 12:15:00'),
('BN013', 'Lê Thị N', '2023-10-01 12:30:00'),
('BN014', 'Phạm Văn O', '2023-10-01 12:45:00'),
('BN015', 'Hoàng Văn P', '2023-10-01 13:00:00'),
('BN016', 'Đỗ Thị Q', '2023-10-01 13:15:00'),
('BN017', 'Bùi Văn R', '2023-10-01 13:30:00'),
('BN018', 'Ngô Thị S', '2023-10-01 13:45:00'),
('BN019', 'Lý Văn T', '2023-10-01 14:00:00'),
('BN020', 'Vũ Thị U', '2023-10-01 14:15:00');

set sql_safe_updates = 0;
delete from Vitals_Logs;
INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time) VALUES
-- 1. Bình thường
('BN001', 75, '120/80', '2023-10-01 10:00:00'),
-- 2. Thiếu Huyết áp (NULL ở giữa)
('BN002', 82, NULL, '2023-10-01 10:05:00'),
-- 3. Nguy kịch (Nhịp tim cao)
('BN003', 135, '150/95', '2023-10-01 10:10:00'),
-- 4. Thiếu Nhịp tim (NULL ở đầu)
('BN004', NULL, '110/70', '2023-10-01 10:15:00'),
-- 5. Bình thường
('BN005', 70, '120/80', '2023-10-01 10:20:00'),
-- 6. Thiếu cả Nhịp tim và Huyết áp (Chỉ có thời gian)
('BN006', NULL, NULL, '2023-10-01 10:25:00'),
-- 7. Nguy kịch (Nhịp tim thấp)
('BN007', 42, '90/50', '2023-10-01 10:30:00'),
-- 8. Bình thường
('BN008', 78, '115/75', '2023-10-01 10:35:00'),
-- 9. Thiếu Huyết áp
('BN009', 88, NULL, '2023-10-01 10:40:00'),
-- 10. Nguy kịch (Cao)
('BN010', 125, '140/90', '2023-10-01 10:45:00'),
-- 11. Thiếu Nhịp tim
('BN011', NULL, '120/80', '2023-10-01 10:50:00'),
-- 12. Bình thường
('BN012', 65, '110/70', '2023-10-01 10:55:00'),
-- 13. Thiếu Huyết áp
('BN013', 92, NULL, '2023-10-01 11:00:00'),
-- 14. Nguy kịch (Thấp)
('BN014', 48, '85/55', '2023-10-01 11:05:00'),
-- 15. Thiếu cả hai
('BN015', NULL, NULL, '2023-10-01 11:10:00'),
-- 16. Bản ghi mới của BN001 (Bình thường)
('BN001', 80, '122/82', '2023-10-01 12:00:00'),
-- 17. Bản ghi mới của BN002 (Nguy kịch)
('BN002', 121, '145/90', '2023-10-01 12:05:00'),
-- 18. Bản ghi mới của BN004 (Vẫn thiếu nhịp tim nhưng có huyết áp mới)
('BN004', NULL, '115/75', '2023-10-01 12:10:00'),
-- 19. Bình thường
('BN016', 74, '118/78', '2023-10-01 12:15:00'),
-- 20. Thiếu Huyết áp
('BN017', 81, NULL, '2023-10-01 12:20:00');



create index index_patient
on Vitals_Logs (Patient_id,Record_Time);

create view ER_Dashboard_View as
select 
	V.Log_ID,
    V.Patient_ID,
    V.Blood_Pressure,
    V.Record_Time,
    p.Full_Name,
    p.Admission_Time,
    case
		when V.Heart_Rate is null then 'Pending'
        else V.Heart_Rate
	end as Heart_Rate,
    case
		when V.Heart_Rate > 120 OR V.Heart_Rate < 50 THEN 'CRITICAL'
        else 'STABLE'
	end as Urgency_Level
from Vitals_Logs V
join Patients p
on V.Patient_ID = p.Patient_ID;

select * from ER_Dashboard_View;

-- 4. Câp nhật bệnh nhân có id là P001 Heart_Rate thành 160
update ER_Dashboard_View
set Heart_Rate = 160
where Patiend_ID = 'P001';
-- Ko chạy được bảo mật thành công



