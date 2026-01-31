import { IsNotEmpty, IsString, IsArray, IsEnum, IsOptional } from 'class-validator';
import { Role } from '@prisma/client';

export class CreateDepartmentDto {
    @IsNotEmpty()
    @IsString()
    name: string;

    @IsOptional()
    @IsArray()
    @IsEnum(Role, { each: true })
    roles?: Role[];
}
