import {injectable} from '@loopback/core';
import {compare, genSalt, hash} from 'bcryptjs';

@injectable()
export class PasswordHasherService {
  async hashPassword(password: string): Promise<string> {
    const salt = await genSalt(10);
    return hash(password, salt);
  }

  async comparePassword(
    providedPassword: string,
    storedPassword: string,
  ): Promise<boolean> {
    return compare(providedPassword, storedPassword);
  }
}
