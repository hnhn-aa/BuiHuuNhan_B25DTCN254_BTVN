USE excalibur;

-- BUILDING
ALTER TABLE building
ADD CONSTRAINT fk_building_host
FOREIGN KEY (host_id) REFERENCES host(id)
ON DELETE CASCADE
ON UPDATE CASCADE;

ALTER TABLE building
ADD CONSTRAINT fk_building_contractor
FOREIGN KEY (contractor_id) REFERENCES contractor(id)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- DESIGN
ALTER TABLE design
ADD CONSTRAINT fk_design_building
FOREIGN KEY (building_id) REFERENCES building(id)
ON DELETE CASCADE
ON UPDATE CASCADE;

ALTER TABLE design
ADD CONSTRAINT fk_design_architect
FOREIGN KEY (architect_id) REFERENCES architect(id)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- WORK
ALTER TABLE work
ADD CONSTRAINT fk_work_building
FOREIGN KEY (building_id) REFERENCES building(id)
ON DELETE CASCADE
ON UPDATE CASCADE;

ALTER TABLE work
ADD CONSTRAINT fk_work_worker
FOREIGN KEY (worker_id) REFERENCES worker(id)
ON DELETE CASCADE
ON UPDATE CASCADE;