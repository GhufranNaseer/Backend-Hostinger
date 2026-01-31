-- CreateIndex
CREATE INDEX "assignments_task_id_idx" ON "assignments"("task_id");

-- CreateIndex
CREATE INDEX "assignments_user_id_idx" ON "assignments"("user_id");

-- CreateIndex
CREATE INDEX "assignments_department_id_idx" ON "assignments"("department_id");

-- CreateIndex
CREATE INDEX "tasks_event_id_idx" ON "tasks"("event_id");
