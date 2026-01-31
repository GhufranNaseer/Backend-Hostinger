-- AlterTable
ALTER TABLE "departments" ADD COLUMN IF NOT EXISTS "roles" TEXT[] DEFAULT ARRAY[]::TEXT[];

-- Update existing records to have empty array
UPDATE "departments" SET "roles" = ARRAY[]::TEXT[] WHERE "roles" IS NULL;
