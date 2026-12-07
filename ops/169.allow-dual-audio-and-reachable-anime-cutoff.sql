-- @operation: export
-- @entity: batch
-- @name: Allow dubbed releases in Not English and reachable Anime cutoff
-- @exportedAt: 2026-12-07T00:00:00.000Z
-- @opIds: 2455, 2456, 2457

-- --- BEGIN op 2455 ( create regular_expression "Dubbed" )
insert into "regular_expressions" ("name", "pattern", "description", "regex101_id") values ('Dubbed', 'Dub(bed|s)?\b', 'Release title marks a dub.', NULL);
-- --- END op 2455

-- --- BEGIN op 2456 ( update custom_format "Not English" )
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES
  ('Not English', 'Dual Audio', 'release_title', 'all', 1, 1),
  ('Not English', 'Dubbed', 'release_title', 'all', 1, 1),
  ('Not English', 'Golumpa', 'release_title', 'all', 1, 1),
  ('Not English', 'KaiDubs', 'release_title', 'all', 1, 1),
  ('Not English', 'KamiFS', 'release_title', 'all', 1, 1),
  ('Not English', 'Koten Gars', 'release_title', 'all', 1, 1),
  ('Not English', 'KS (Not Dual Audio)', 'release_title', 'all', 1, 1),
  ('Not English', 'torenter69', 'release_title', 'all', 1, 1),
  ('Not English', 'Yamei', 'release_title', 'all', 1, 1);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES
  ('Not English', 'Dual Audio', 'Dual Audio'),
  ('Not English', 'Dubbed', 'Dubbed'),
  ('Not English', 'Golumpa', 'Golumpa'),
  ('Not English', 'KaiDubs', 'KaiDubs'),
  ('Not English', 'KamiFS', 'KamiFS'),
  ('Not English', 'Koten Gars', 'Koten_Gars'),
  ('Not English', 'KS (Not Dual Audio)', 'KS (Not Dual Audio)'),
  ('Not English', 'torenter69', 'torenter69'),
  ('Not English', 'Yamei', 'Yameii');
-- --- END op 2456

-- --- BEGIN op 2457 ( update quality_profile "1080p Anime" )
update "quality_profiles" set "upgrade_until_score" = 600000 where "name" = '1080p Anime' and "upgrade_until_score" = 888888;
-- --- END op 2457
