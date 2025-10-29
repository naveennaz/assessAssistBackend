import {Entity, model, property, hasMany} from '@loopback/repository';

@model({settings: {strict: false, mysql: {table: 'psychologists'}}})
export class Psychologist extends Entity {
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
  licenseNumber: string;

  @property({
    type: 'string',
    required: false,
  })
  specialization?: string;

  @property({
    type: 'string',
    required: false,
  })
  credentials?: string; // e.g., "PhD, Licensed Clinical Psychologist"

  @property({
    type: 'string',
    required: false,
  })
  clinicName?: string;

  @property({
    type: 'string',
    required: false,
  })
  clinicAddress?: string;

  @property({
    type: 'boolean',
    default: true,
  })
  isActive?: boolean;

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

  // Define well-known properties here to keep strict-mode happy
  [prop: string]: any;

  constructor(data?: Partial<Psychologist>) {
    super(data);
  }
}

export interface PsychologistRelations {
  // describe navigational properties here
}

export type PsychologistWithRelations = Psychologist & PsychologistRelations;
