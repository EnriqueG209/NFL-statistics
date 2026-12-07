/* add.sql   ADD PAGE: saves the form as a new row      (Part 4, Step 11 of the guide)
   One INSERT. Each placeholder matches the "name" of a box in ADD_FORM in
   settings.py: a box named "title" fills :title. An empty box arrives as
   NULL. Leave the primary key out, so SQLite numbers the new row itself.
   Placeholders: one for each box in ADD_FORM, written :name

   The library version: projects/library_example/queries/add.sql
   Write your SQL below this comment. */

-- Inserts a new player using values submitted in the form
INSERT INTO players
(first_name, last_name, position,
 jersey_number, birth_date, team_id)
VALUES
(:first_name, :last_name, :position,
 :jersey_number, :birth_date, :team_id);