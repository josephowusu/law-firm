export declare class MatterService {
    private repo;
    constructor();
    /**
     * Generate matter ID based on configured pattern
     * Patterns supported:
     * - YEAR-DEPT-SEQ: 2025-LIT-0001
     * - DEPT-YEAR-SEQ: LIT-2025-0001
     * - SEQ-YEAR-DEPT: 0001-2025-LIT
     * - Custom with prefix
     */
    generateMatterId(departmentId?: number): Promise<string>;
    /**
     * Get department ID from lawyer
     */
    getDepartmentIdFromLawyer(lawyerId: number): Promise<number | null>;
}
//# sourceMappingURL=service.d.ts.map