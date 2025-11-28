import { Request, Response, NextFunction } from 'express';
export interface AuthUser {
    id: number;
    username: string;
    employee_id: number;
    department_id: number;
    role_id: number;
}
declare global {
    namespace Express {
        interface Request {
            user?: AuthUser;
        }
    }
}
export declare const authenticate: (req: Request, res: Response, next: NextFunction) => Promise<void>;
export declare const optionalAuth: (req: Request, res: Response, next: NextFunction) => Promise<void>;
//# sourceMappingURL=auth.d.ts.map