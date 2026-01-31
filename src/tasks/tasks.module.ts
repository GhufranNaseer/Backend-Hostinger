import { Module } from '@nestjs/common';
import { TasksService } from './tasks.service';
import { TasksController } from './tasks.controller';
import { CsvParserService } from './csv-parser.service';
import { ImportService } from './import.service';

@Module({
    controllers: [TasksController],
    providers: [TasksService, CsvParserService, ImportService],
    exports: [TasksService],
})
export class TasksModule { }
