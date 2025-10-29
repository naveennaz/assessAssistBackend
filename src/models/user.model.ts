import {Entity, model, property} from '@loopback/repository';

@model()
export class User extends Entity {
  @property({
    type: 'number',
    id: true,
    generated: true,
  })
  id?: number;

  @property({
    type: 'string',
    required: true,
  })
  firstName: string;

  @property({
    type: 'string',
    required: true,
  })
  lastName: string;

  @property({
    type: 'string',
    required: true,
    index: {
      unique: true,
    },
  })
  email: string;

  @property({
    type: 'string',
    required: false,
  })
  phone?: string;

  @property({
    type: 'string',
    required: true,
  })
  password: string;

  @property({
    type: 'number',
    required: true,
  })
  roleId: number;

  @property({
    type: 'string',
  })
  dateOfBirth?: string;

  @property({
    type: 'string',
  })
  gender?: string;

  @property({
    type: 'string',
  })
  address?: string;

  @property({
    type: 'string',
  })
  licenseNumber?: string;

  @property({
    type: 'string',
  })
  specialization?: string;

  @property({
    type: 'string',
  })
  credentials?: string;

  @property({
    type: 'string',
  })
  clinicName?: string;

  @property({
    type: 'string',
  })
  clinicAddress?: string;

  @property({
    type: 'string',
  })
  emergencyContact?: string;

  @property({
    type: 'string',
  })
  emergencyPhone?: string;

  @property({
    type: 'string',
  })
  medicalHistory?: string;

  @property({
    type: 'number',
  })
  assignedPsychologistId?: number;

  @property({
    type: 'boolean',
    default: true,
  })
  isActive: boolean;

  @property({
    type: 'date',
    default: () => new Date(),
  })
  createdAt?: Date;

  @property({
    type: 'date',
    default: () => new Date(),
  })
  updatedAt?: Date;

  constructor(data?: Partial<User>) {
    super(data);
  }
}

export interface UserRelations {
  // describe navigational properties here
}

export type UserWithRelations = User & UserRelations;
