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
} from '@loopback/rest';
import {RolePermission} from '../models';
import {RolePermissionRepository} from '../repositories';

export class RolePermissionController {
  constructor(
    @repository(RolePermissionRepository)
    public rolePermissionRepository: RolePermissionRepository,
  ) {}

  @post('/role-permissions')
  @response(200, {
    description: 'RolePermission model instance',
    content: {'application/json': {schema: getModelSchemaRef(RolePermission)}},
  })
  async create(
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(RolePermission, {
            title: 'NewRolePermission',
            exclude: ['id'],
          }),
        },
      },
    })
    rolePermission: Omit<RolePermission, 'id'>,
  ): Promise<RolePermission> {
    return this.rolePermissionRepository.create(rolePermission);
  }

  @post('/role-permissions/assign')
  @response(200, {
    description: 'Assign permissions to a role',
    content: {'application/json': {schema: {type: 'object'}}},
  })
  async assignPermissions(
    @requestBody({
      content: {
        'application/json': {
          schema: {
            type: 'object',
            required: ['roleId', 'permissionIds'],
            properties: {
              roleId: {type: 'number'},
              permissionIds: {type: 'array', items: {type: 'number'}},
            },
          },
        },
      },
    })
    data: {roleId: number; permissionIds: number[]},
  ): Promise<{message: string; count: number}> {
    // First, delete existing permissions for this role
    await this.rolePermissionRepository.deleteAll({roleId: data.roleId});

    // Then, create new permission assignments
    const promises = data.permissionIds.map(permissionId =>
      this.rolePermissionRepository.create({
        roleId: data.roleId,
        permissionId: permissionId,
      }),
    );

    await Promise.all(promises);

    return {
      message: 'Permissions assigned successfully',
      count: data.permissionIds.length,
    };
  }

  @get('/role-permissions/count')
  @response(200, {
    description: 'RolePermission model count',
    content: {'application/json': {schema: CountSchema}},
  })
  async count(
    @param.where(RolePermission) where?: Where<RolePermission>,
  ): Promise<Count> {
    return this.rolePermissionRepository.count(where);
  }

  @get('/role-permissions')
  @response(200, {
    description: 'Array of RolePermission model instances',
    content: {
      'application/json': {
        schema: {
          type: 'array',
          items: getModelSchemaRef(RolePermission, {includeRelations: true}),
        },
      },
    },
  })
  async find(
    @param.filter(RolePermission) filter?: Filter<RolePermission>,
  ): Promise<RolePermission[]> {
    return this.rolePermissionRepository.find(filter);
  }

  @get('/role-permissions/{id}')
  @response(200, {
    description: 'RolePermission model instance',
    content: {
      'application/json': {
        schema: getModelSchemaRef(RolePermission, {includeRelations: true}),
      },
    },
  })
  async findById(
    @param.path.number('id') id: number,
    @param.filter(RolePermission, {exclude: 'where'})
    filter?: FilterExcludingWhere<RolePermission>,
  ): Promise<RolePermission> {
    return this.rolePermissionRepository.findById(id, filter);
  }

  @patch('/role-permissions/{id}')
  @response(204, {
    description: 'RolePermission PATCH success',
  })
  async updateById(
    @param.path.number('id') id: number,
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(RolePermission, {partial: true}),
        },
      },
    })
    rolePermission: RolePermission,
  ): Promise<void> {
    await this.rolePermissionRepository.updateById(id, rolePermission);
  }

  @del('/role-permissions/{id}')
  @response(204, {
    description: 'RolePermission DELETE success',
  })
  async deleteById(@param.path.number('id') id: number): Promise<void> {
    await this.rolePermissionRepository.deleteById(id);
  }
}
