ALTER TABLE whispers
  ALTER COLUMN recipient_username DROP NOT NULL,
  ADD COLUMN recipient_mode TEXT NOT NULL DEFAULT 'username';

ALTER TABLE whispers
  ADD CONSTRAINT whispers_recipient_mode_check
  CHECK (
    (recipient_mode = 'username' AND recipient_username IS NOT NULL)
    OR (recipient_mode = 'anyone' AND recipient_username IS NULL)
  );
