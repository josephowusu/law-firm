import argon2 from 'argon2';
import crypto from 'crypto';
/**
 * Hash password using Argon2id
 */
export async function hashPassword(password) {
    return argon2.hash(password, {
        type: argon2.argon2id,
        memoryCost: 65536, // 64 MB
        timeCost: 3,
        parallelism: 4,
    });
}
/**
 * Verify password against hash
 */
export async function verifyPassword(hash, password) {
    try {
        return await argon2.verify(hash, password);
    }
    catch (error) {
        return false;
    }
}
/**
 * Generate secure random session ID
 */
export function generateSessionId() {
    return crypto.randomBytes(32).toString('hex');
}
/**
 * Generate UUID v4
 */
export function generateUUID() {
    return crypto.randomUUID();
}
//# sourceMappingURL=crypto.js.map