-- Findr: CICS Building destination map and directory synchronization.
-- Run this script in Supabase SQL Editor after schema.sql.
-- The room records created here power BOTH the clickable building map and destination directory.

-- Remove obsolete or incorrectly placed records that are explicitly replaced by the corrected plan.
-- Existing report rows are preserved; their room_id becomes NULL where a room is removed.
delete from public.rooms r
using public.floors f, public.buildings b
where r.floor_id=f.id and f.building_id=b.id and b.building_name='CICS Building'
  and ((f.floor_number=1 and r.room_number='FACULTY-TOILET')
    or (f.floor_number=2 and r.room_number='B')
    or (f.floor_number=4 and r.room_number='PHYSICS-LAB'));

-- Remove any other stale room entries on floors 1-4 so the directory cannot show
-- destinations assigned to the wrong floor. Floor 5 is intentionally left unchanged.
delete from public.rooms r
using public.floors f, public.buildings b
where r.floor_id=f.id and f.building_id=b.id and b.building_name='CICS Building'
  and ((f.floor_number=1 and r.room_number not in ('101','102','103','104','105','106','ORGS-OFFICE','UTILITY','WOMENS-TOILET','ALL-GENDERS-BATHROOM'))
    or (f.floor_number=2 and r.room_number not in ('201','202','A','C','D','E','FACULTY-TOILET'))
    or (f.floor_number=3 and r.room_number not in ('LAB1','LAB2','LAB3','LAB4','LAB5','LAB6','WOMENS-TOILET','MENS-TOILET'))
    or (f.floor_number=4 and r.room_number not in ('401','402','SMART-CLASSROOM','EDL','TECH-LAB','ITL','WOMENS-TOILET','MENS-TOILET')));

insert into public.rooms (floor_id, room_name, room_number, room_type, description)
select f.id, x.room_name, x.room_number, x.room_type, x.description
from public.floors f
join public.buildings b on b.id=f.building_id
join (values
  -- FIRST FLOOR: six numbered rooms, orgs office before Room 101, utility after Room 106.
  (1, 'Room 101', '101', 'Classroom', 'Room 101'),
  (1, 'Room 102', '102', 'Classroom', 'Room 102'),
  (1, 'Room 103', '103', 'Classroom', 'Room 103'),
  (1, 'Room 104', '104', 'Classroom', 'Room 104'),
  (1, 'Room 105', '105', 'Classroom', 'Room 105'),
  (1, 'Room 106', '106', 'Classroom', 'Room 106'),
  (1, 'CICS Orgs Office', 'ORGS-OFFICE', 'Office', 'CICS Organizations Office'),
  (1, 'Utility Room', 'UTILITY', 'Facility', 'Utility Room'),
  (1, 'Women''s Toilet', 'WOMENS-TOILET', 'Restroom', 'Women''s Toilet'),
  (1, 'All-Genders Bathroom', 'ALL-GENDERS-BATHROOM', 'Restroom', 'All-Genders Bathroom'),

  -- SECOND FLOOR: six destinations; faculty toilet marker is shown at both sides of the plan.
  (2, 'Room 201', '201', 'Classroom', 'Room 201'),
  (2, 'Room 202', '202', 'Classroom', 'Room 202'),
  (2, 'CPE Faculty', 'A', 'Office', 'CPE Faculty'),
  (2, 'Consultation Office', 'C', 'Office', 'Consultation Office'),
  (2, 'CICS Faculty', 'D', 'Office', 'CICS Faculty'),
  (2, 'Dean''s Office', 'E', 'Office', 'Dean''s Office'),
  (2, 'Faculty Toilet', 'FACULTY-TOILET', 'Restroom', 'Faculty Toilet'),

  -- THIRD FLOOR.
  (3, 'Lab 1', 'LAB1', 'Laboratory', 'Laboratory 1'),
  (3, 'Lab 2', 'LAB2', 'Laboratory', 'Laboratory 2'),
  (3, 'Lab 3', 'LAB3', 'Laboratory', 'Laboratory 3'),
  (3, 'Lab 4', 'LAB4', 'Laboratory', 'Laboratory 4'),
  (3, 'Lab 5', 'LAB5', 'Laboratory', 'Laboratory 5'),
  (3, 'Lab 6', 'LAB6', 'Laboratory', 'Laboratory 6'),
  (3, 'Women''s Toilet', 'WOMENS-TOILET', 'Restroom', 'Women''s Toilet'),
  (3, 'Men''s Toilet', 'MENS-TOILET', 'Restroom', 'Men''s Toilet'),

  -- FOURTH FLOOR: Room 402 and Physics Lab are one destination; EDL is between Smart and Tech Lab.
  (4, 'Room 401', '401', 'Classroom', 'Room 401'),
  (4, 'Room 402 / Physics Lab', '402', 'Laboratory', 'Room 402 and Physics Lab are one room'),
  (4, 'Smart Classroom', 'SMART-CLASSROOM', 'Classroom', 'Smart Classroom'),
  (4, 'EDL', 'EDL', 'Laboratory', 'EDL'),
  (4, 'Tech Lab', 'TECH-LAB', 'Laboratory', 'Technology Laboratory'),
  (4, 'ITL', 'ITL', 'Laboratory', 'ITL'),
  (4, 'Women''s Toilet', 'WOMENS-TOILET', 'Restroom', 'Women''s Toilet'),
  (4, 'Men''s Toilet', 'MENS-TOILET', 'Restroom', 'Men''s Toilet'),

  -- FIFTH FLOOR remains unchanged.
  (5, 'Room 501', '501', 'Classroom', 'Room 501'),
  (5, 'Room 502', '502', 'Classroom', 'Room 502'),
  (5, 'Room 503', '503', 'Classroom', 'Room 503'),
  (5, 'Room 504', '504', 'Classroom', 'Room 504'),
  (5, 'Room 505', '505', 'Classroom', 'Room 505'),
  (5, 'Room 506', '506', 'Classroom', 'Room 506')
) as x(floor_number, room_name, room_number, room_type, description)
  on x.floor_number=f.floor_number
where b.building_name='CICS Building'
on conflict (floor_id, room_number) do update
set room_name=excluded.room_name,
    room_type=excluded.room_type,
    description=excluded.description;
