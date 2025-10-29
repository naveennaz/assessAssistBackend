import {Entity, model, property} from '@loopback/repository';

@model()
export class RolePermission extends Entity {
  @property({
    type: 'number',
    id: true,
    generated: true,
  })
  id?: number;

  @property({
    type: 'number',
    required: true,
  })
  roleId: number;

  @property({
    type: 'number',
    required: true,
  })
  permissionId: number;

  @property({
    type: 'date',
    default: () => new Date(),
  })
  createdAt?: string;

  constructor(data?: Partial<RolePermission>) {
    super(data);
  }
}

export interface RolePermissionRelations {
  // describe navigational properties here
}

export type RolePermissionWithRelations = RolePermission & RolePermissionRelations;
