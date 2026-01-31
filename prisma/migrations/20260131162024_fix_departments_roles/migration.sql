-- AlterTable
ALTER TABLE "departments" ADD COLUMN IF NOT EXISTS "roles" "Role"[] DEFAULT ARRAY[]::"Role"[];

-- Update existing records to have empty array
UPDATE "departments" SET "roles" = ARRAY[]::"Role"[] WHERE "roles" IS NULL;
