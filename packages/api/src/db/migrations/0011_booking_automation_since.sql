-- Automated booking texts apply only to contacts and appointments created after
-- this feature went live, so deploying it does not text people already in the CRM.
INSERT INTO "app_settings" ("key", "value")
  VALUES ('booking.automation_since', to_char(now() AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'))
  ON CONFLICT ("key") DO NOTHING;
