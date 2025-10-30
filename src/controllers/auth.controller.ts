import {inject} from '@loopback/core';
import {
  Count,
  CountSchema,
  Filter,
  FilterExcludingWhere,
  repository,
  Where,
} from '@loopback/repository';
import {
  post,
  param,
  get,
  getModelSchemaRef,
  patch,
  put,
  del,
  requestBody,
  response,
  HttpErrors,
} from '@loopback/rest';
import {User} from '../models';
import {UserRepository, RoleRepository, PermissionRepository, RolePermissionRepository} from '../repositories';
import {JwtService, PasswordHasherService} from '../services';

export class AuthController {
  constructor(
    @repository(UserRepository)
    public userRepository: UserRepository,
    @repository(RoleRepository)
    public roleRepository: RoleRepository,
    @repository(PermissionRepository)
    public permissionRepository: PermissionRepository,
    @repository(RolePermissionRepository)
    public rolePermissionRepository: RolePermissionRepository,
    @inject('services.JwtService')
    public jwtService: JwtService,
    @inject('services.PasswordHasherService')
    public passwordHasher: PasswordHasherService,
  ) {}

  @post('/auth/login')
  @response(200, {
    description: 'User login',
    content: {
      'application/json': {
        schema: {
          type: 'object',
          properties: {
            token: {type: 'string'},
            user: {
              type: 'object',
              properties: {
                id: {type: 'number'},
                email: {type: 'string'},
                firstName: {type: 'string'},
                lastName: {type: 'string'},
                roleId: {type: 'number'},
                role: {type: 'object'},
                permissions: {type: 'array'},
              },
            },
          },
        },
      },
    },
  })
  async login(
    @requestBody({
      content: {
        'application/json': {
          schema: {
            type: 'object',
            required: ['email', 'password'],
            properties: {
              email: {type: 'string'},
              password: {type: 'string'},
            },
          },
        },
      },
    })
    credentials: {email: string; password: string},
  ): Promise<{token: string; user: any}> {
    // Find user by email
    const user = await this.userRepository.findOne({
      where: {email: credentials.email},
    });

    if (!user) {
      throw new HttpErrors.Unauthorized('Invalid email or password');
    }

    // Check if user is active
    if (!user.isActive) {
      throw new HttpErrors.Unauthorized('Account is inactive');
    }

    // Verify password
    const isPasswordValid = await this.passwordHasher.comparePassword(
      credentials.password,
      user.password,
    );

    if (!isPasswordValid) {
      throw new HttpErrors.Unauthorized('Invalid email or password');
    }

    // Get user's role
    const role = await this.roleRepository.findById(user.roleId);

    // Get user's permissions through role
    const rolePermissions = await this.rolePermissionRepository.find({
      where: {roleId: user.roleId},
    });

    const permissionIds = rolePermissions.map(rp => rp.permissionId);
    const permissions = await this.permissionRepository.find({
      where: {id: {inq: permissionIds}},
    });

    // Generate JWT token
    const token = this.jwtService.generateToken({
      userId: user.id!,
      email: user.email,
      roleId: user.roleId,
    });

    // Return token and user info (excluding password)
    return {
      token,
      user: {
        id: user.id,
        email: user.email,
        firstName: user.firstName,
        lastName: user.lastName,
        roleId: user.roleId,
        isActive: user.isActive,
        role: {
          id: role.id,
          name: role.name,
          description: role.description,
        },
        permissions: permissions.map(p => ({
          id: p.id,
          name: p.name,
          resource: p.resource,
          action: p.action,
          description: p.description,
        })),
      },
    };
  }

  @post('/auth/logout')
  @response(204, {
    description: 'User logout',
  })
  async logout(): Promise<void> {
    // With JWT, logout is handled on client side by removing the token
    // This endpoint is here for consistency and future session management
    return;
  }

  @get('/auth/me')
  @response(200, {
    description: 'Get current user info',
    content: {
      'application/json': {
        schema: {
          type: 'object',
        },
      },
    },
  })
  async getCurrentUser(
    @param.header.string('Authorization') authHeader?: string,
  ): Promise<any> {
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      throw new HttpErrors.Unauthorized('No token provided');
    }

    const token = authHeader.replace('Bearer ', '');
    const payload = this.jwtService.verifyToken(token);

    const user = await this.userRepository.findById(payload.userId);

    if (!user || !user.isActive) {
      throw new HttpErrors.Unauthorized('User not found or inactive');
    }

    // Get user's role
    const role = await this.roleRepository.findById(user.roleId);

    // Get user's permissions through role
    const rolePermissions = await this.rolePermissionRepository.find({
      where: {roleId: user.roleId},
    });

    const permissionIds = rolePermissions.map(rp => rp.permissionId);
    const permissions = await this.permissionRepository.find({
      where: {id: {inq: permissionIds}},
    });

    return {
      id: user.id,
      email: user.email,
      firstName: user.firstName,
      lastName: user.lastName,
      roleId: user.roleId,
      phone: user.phone,
      isActive: user.isActive,
      role: {
        id: role.id,
        name: role.name,
        description: role.description,
      },
      permissions: permissions.map(p => ({
        id: p.id,
        name: p.name,
        resource: p.resource,
        action: p.action,
        description: p.description,
      })),
    };
  }
}
