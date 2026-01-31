import {
    Controller,
    Get,
    Post,
    Param,
    UseGuards,
    UseInterceptors,
    UploadedFile,
    BadRequestException,
    Body,
} from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import { TasksService } from './tasks.service';
import { ImportService } from './import.service';
import { JwtAuthGuard } from '../auth/guards/jwt-auth.guard';
import { RolesGuard } from '../auth/guards/roles.guard';
import { Roles } from '../auth/decorators/roles.decorator';
import { CurrentUser } from '../auth/decorators/current-user.decorator';

@Controller('tasks')
@UseGuards(JwtAuthGuard)
export class TasksController {
    constructor(
        private readonly tasksService: TasksService,
        private readonly importService: ImportService,
    ) { }

    @Post('upload-preview/:eventId')
    @UseGuards(RolesGuard)
    @Roles('ADMIN')
    @UseInterceptors(FileInterceptor('file'))
    async uploadPreview(@Param('eventId') eventId: string, @UploadedFile() file: Express.Multer.File) {
        if (!file) {
            throw new BadRequestException('No file uploaded');
        }

        // Support both CSV and Excel
        if (!file.originalname.match(/\.(csv|xlsx|xls)$/)) {
            throw new BadRequestException('Only CSV and Excel files are allowed');
        }

        return this.importService.parseAndPreview(file.buffer);
    }

    @Post('confirm-import/:eventId')
    @UseGuards(RolesGuard)
    @Roles('ADMIN')
    async confirmImport(
        @Param('eventId') eventId: string,
        @Body() body: { tasks: any[] },
        @CurrentUser() user: any
    ) {
        if (!body.tasks || !Array.isArray(body.tasks) || body.tasks.length === 0) {
            throw new BadRequestException('No tasks provided to confirm');
        }
        return this.tasksService.confirmImport(eventId, user.id, body.tasks);
    }

    @Post('upload-csv/:eventId')
    @UseGuards(RolesGuard)
    @Roles('ADMIN')
    @UseInterceptors(FileInterceptor('file'))
    async uploadCSV(@Param('eventId') eventId: string, @UploadedFile() file: Express.Multer.File) {
        if (!file) {
            throw new BadRequestException('No file uploaded');
        }

        if (!file.originalname.endsWith('.csv')) {
            throw new BadRequestException('Only CSV files are allowed');
        }

        return this.tasksService.uploadCSV(eventId, file);
    }

    @Get('event/:eventId')
    @UseGuards(RolesGuard)
    @Roles('ADMIN')
    getEventTasks(@Param('eventId') eventId: string) {
        return this.tasksService.getEventTasks(eventId);
    }

    @Get('my-tasks')
    getMyTasks(@CurrentUser() user: any) {
        return this.tasksService.getMyTasks(user.id, user.departmentId);
    }

    @Get(':id')
    findOne(@Param('id') id: string) {
        return this.tasksService.findOne(id);
    }
}
