/**
 * Hash password using Argon2id
 */
export declare function hashPassword(password: string): Promise<string>;
/**
 * Verify password against hash
 */
export declare function verifyPassword(hash: string, password: string): Promise<boolean>;
/**
 * Generate secure random session ID
 */
export declare function generateSessionId(): string;
/**
 * Generate UUID v4
 */
export declare function generateUUID(): string;
//# sourceMappingURL=crypto.d.ts.map