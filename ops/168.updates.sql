-- @operation: export
-- @entity: batch
-- @name: Updates
-- @exportedAt: 2026-11-20T10:05:35.502Z
-- @opIds: 2443, 2444, 2445, 2446, 2447, 2448, 2449, 2450, 2451, 2452, 2453, 2454

-- --- BEGIN op 2443 ( update quality_profile "1080p Anime" )
update "quality_profiles" set "upgrade_score_increment" = 100000 where "name" = '1080p Anime' and "upgrade_score_increment" = 1;
-- --- END op 2443

-- --- BEGIN op 2444 ( update quality_profile "1080p Cartoon" )
update "quality_profiles" set "upgrade_score_increment" = 100000 where "name" = '1080p Cartoon' and "upgrade_score_increment" = 1;
-- --- END op 2444

-- --- BEGIN op 2445 ( update quality_profile "1080p Anime" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT '1080p Anime', 'Remux', 'radarr', -999999
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = '1080p Anime'
    AND custom_format_name = 'Remux'
    AND arr_type = 'radarr'
);
-- --- END op 2445

-- --- BEGIN op 2446 ( update quality_profile "1080p Anime" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT '1080p Anime', 'Remux', 'sonarr', -999999
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = '1080p Anime'
    AND custom_format_name = 'Remux'
    AND arr_type = 'sonarr'
);
-- --- END op 2446

-- --- BEGIN op 2447 ( update quality_profile "1080p Anime" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = '1080p Anime'
  AND custom_format_name = 'Remux'
  AND arr_type = 'all'
  AND score = -999999;
-- --- END op 2447

-- --- BEGIN op 2448 ( update quality_profile "1080p Anime" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = '1080p Anime'
  AND custom_format_name = 'Remux'
  AND arr_type = 'radarr'
  AND score = -999999;
-- --- END op 2448

-- --- BEGIN op 2449 ( update quality_profile "1080p Anime" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = '1080p Anime'
  AND custom_format_name = 'Remux'
  AND arr_type = 'sonarr'
  AND score = -999999;
-- --- END op 2449

-- --- BEGIN op 2450 ( create custom_format "ViETNAM" )
insert into "custom_formats" ("name", "description") values ('ViETNAM', '');
-- --- END op 2450

-- --- BEGIN op 2451 ( update custom_format "ViETNAM" )
update "custom_formats" set "description" = 'ViETNAM' where "name" = 'ViETNAM' and "description" = '';
-- --- END op 2451

-- --- BEGIN op 2452 ( update custom_format "ViETNAM" )
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
VALUES ('ViETNAM', 'ViETNAM', 'release_group', 'all', 0, 0);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('ViETNAM', 'ViETNAM', 'ViETNAM');
-- --- END op 2452

-- --- BEGIN op 2453 ( update quality_profile "1080p Anime" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT '1080p Anime', 'ViETNAM', 'radarr', -999999
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = '1080p Anime'
    AND custom_format_name = 'ViETNAM'
    AND arr_type = 'radarr'
);
-- --- END op 2453

-- --- BEGIN op 2454 ( update quality_profile "1080p Anime" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT '1080p Anime', 'ViETNAM', 'sonarr', -999999
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = '1080p Anime'
    AND custom_format_name = 'ViETNAM'
    AND arr_type = 'sonarr'
);
-- --- END op 2454
