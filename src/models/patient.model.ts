import {Entity, model, property, belongsTo, hasMany} from '@loopback/repository';
import {Psychologist} from './psychologist.model';
import {Assessment} from './assessment.model';

@model({settings: {strict: false, mysql: {table: 'patients'}}})
export class Patient extends Entity {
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
    type: 'date',
    required: true,
  })
  dateOfBirth: Date;

  @property({
    type: 'string',
    required: true,
    jsonSchema: {
      enum: ['male', 'female', 'other', 'prefer-not-to-say'],
    },
  })
  gender: string;

  @property({
    type: 'string',
    required: false,
  })
  email?: string;

  @property({
    type: 'string',
    required: false,
  })
  phone?: string;

  @property({
    type: 'string',
    required: false,
  })
  address?: string;

  @property({
    type: 'string',
    required: false,
  })
  emergencyContact?: string;

  @property({
    type: 'string',
    required: false,
  })
  emergencyPhone?: string;

  @property({
    type: 'string',
    required: false,
  })
  medicalHistory?: string; // Can be JSON string for complex data

  @property({
    type: 'string',
    required: false,
  })
  notes?: string; // General notes about the patient

  @property({
    type: 'boolean',
    default: true,
  })
  isActive?: boolean;

  @belongsTo(() => Psychologist)
  psychologistId: number;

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

  @hasMany(() => Assessment)
  assessments: Assessment[];

  // Define well-known properties here to keep strict-mode happy
  [prop: string]: any;

  constructor(data?: Partial<Patient>) {
    super(data);
  }
}

export interface PatientRelations {
  psychologist?: Psychologist;
  assessments?: Assessment[];
}

export type PatientWithRelations = Patient & PatientRelations;
