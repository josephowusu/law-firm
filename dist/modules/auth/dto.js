import { z } from 'zod';
// Login DTO
export const loginSchema = z.object({
    body: z.object({
        username: z.string().min(1, 'Username is required'),
        password: z.string().min(1, 'Password is required'),
    }),
});
//# sourceMappingURL=dto.js.map