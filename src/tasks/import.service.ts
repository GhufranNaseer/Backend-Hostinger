import { Injectable, BadRequestException } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';
import * as XLSX from 'xlsx';

export interface ParseResult {
    preview: ImportPreviewRow[];
    stats: {
        total: number;
        valid: number;
        warnings: number;
        errors: number;
    };
}

export interface ImportPreviewRow {
    sNo: number | null;
    taskName: string;
    description: string;
    departmentName: string;
    remark?: string;
    userName?: string;

    // Validation Status
    isValid: boolean;
    errors: string[];
    warnings: string[];

    // Resolved IDs (if found)
    departmentId?: string;
    userId?: string;
}

@Injectable()
export class ImportService {
    constructor(private prisma: PrismaService) { }

    // Column Mapping "Dictionary"
    private readonly COLUMN_MAP = {
        sNo: ['s.no', 'sno', 'serial', 'no', 'id'],
        taskName: ['task', 'task name', 'activity', 'work', 'item'],
        description: ['description', 'desc', 'details', 'spec'],
        departmentName: ['department', 'dept', 'category', 'trade'],
        remark: ['remark', 'remarks', 'note', 'notes', 'comment', 'comments'], // New field
        userName: ['name', 'user', 'assignee', 'contractor'], // Normalized from "Name"
    };

    async parseAndPreview(buffer: Buffer): Promise<ParseResult> {
        const workbook = XLSX.read(buffer, { type: 'buffer' });
        const sheetName = workbook.SheetNames[0];
        const sheet = workbook.Sheets[sheetName];

        // precise header parsing
        const rawData: any[] = XLSX.utils.sheet_to_json(sheet, { defval: '' }); // get raw objects

        if (rawData.length === 0) {
            throw new BadRequestException('File is empty');
        }

        // 1. Identify Headers from the first row keys
        const fileHeaders = Object.keys(rawData[0]);
        const headerMap = this.mapHeaders(fileHeaders);

        // 2. Fetch Users and Departments for Lookups
        const [users, departments] = await Promise.all([
            this.prisma.user.findMany({ select: { id: true, name: true, email: true } }),
            this.prisma.department.findMany({ select: { id: true, name: true } }),
        ]);

        // Helper to normalize strings for comparison
        const normalize = (s: string) => s?.toLowerCase().trim() || '';

        const processedRows: ImportPreviewRow[] = [];
        const stats = { total: 0, valid: 0, warnings: 0, errors: 0 };

        for (const row of rawData) {
            const previewRow: ImportPreviewRow = {
                sNo: null,
                taskName: '',
                description: '',
                departmentName: '',
                remark: '',
                userName: '',
                isValid: true,
                errors: [],
                warnings: [],
            };

            // Map Data
            if (headerMap.sNo) previewRow.sNo = parseInt(row[headerMap.sNo], 10) || null;
            if (headerMap.taskName) previewRow.taskName = String(row[headerMap.taskName] || '').trim();
            if (headerMap.description) previewRow.description = String(row[headerMap.description] || '').trim();
            if (headerMap.departmentName) previewRow.departmentName = String(row[headerMap.departmentName] || '').trim();
            if (headerMap.remark) previewRow.remark = String(row[headerMap.remark] || '').trim();
            if (headerMap.userName) previewRow.userName = String(row[headerMap.userName] || '').trim();

            // Validation logic
            if (!previewRow.sNo) {
                previewRow.errors.push('Missing or invalid S.No');
            }
            if (!previewRow.taskName) {
                previewRow.errors.push('Missing Task Name');
            }
            if (!previewRow.departmentName) {
                previewRow.errors.push('Missing Department');
            }

            // Relationship Matching (Warnings only, not blocking)
            if (previewRow.departmentName) {
                const dept = departments.find(d => normalize(d.name) === normalize(previewRow.departmentName));
                if (dept) {
                    previewRow.departmentId = dept.id;
                } else {
                    previewRow.warnings.push(`Department '${previewRow.departmentName}' not found in system.`);
                }
            }

            if (previewRow.userName) {
                const user = users.find(u => normalize(u.name) === normalize(previewRow.userName || '') || normalize(u.email) === normalize(previewRow.userName || ''));
                if (user) {
                    previewRow.userId = user.id;
                } else {
                    previewRow.warnings.push(`User '${previewRow.userName}' not found.`);
                }
            }

            // Update Stats
            if (previewRow.errors.length > 0) {
                previewRow.isValid = false;
                stats.errors++;
            } else if (previewRow.warnings.length > 0) {
                stats.warnings++;
                stats.valid++; // Still valid for import, just has warnings
            } else {
                stats.valid++;
            }

            stats.total++;
            processedRows.push(previewRow);
        }

        return { preview: processedRows, stats };
    }

    private mapHeaders(headers: string[]): { [key: string]: string } {
        const result: { [key: string]: string } = {};
        const usedHeaders = new Set<string>();

        const normalize = (s: string) => s.toLowerCase().replace(/[^a-z0-9]/g, '');

        for (const [field, possibleMatches] of Object.entries(this.COLUMN_MAP)) {
            // Find best match in file headers
            const match = headers.find(h => {
                const normH = normalize(h);
                return possibleMatches.some(p => normalize(p) === normH || normH.includes(normalize(p)));
            });

            if (match && !usedHeaders.has(match)) {
                result[field] = match;
                usedHeaders.add(match);
            }
        }
        return result;
    }
}
