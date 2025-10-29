import {Entity, model, property, belongsTo} from '@loopback/repository';
import {Psychologist} from './psychologist.model';
import {Patient} from './patient.model';

@model({settings: {strict: false, mysql: {table: 'assessments'}}})
export class Assessment extends Entity {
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
  title: string;

  @property({
    type: 'string',
    required: false,
  })
  description?: string;

  @property({
    type: 'string',
    required: false,
  })
  assessmentType?: string; // e.g., "Initial Assessment", "Follow-up", "Psychological Evaluation"

  @property({
    type: 'string',
    required: true,
    jsonSchema: {
      enum: ['scheduled', 'in-progress', 'completed', 'cancelled'],
    },
    default: 'scheduled',
  })
  status: string;

  @property({
    type: 'date',
    required: false,
  })
  scheduledDate?: Date;

  @property({
    type: 'date',
    required: false,
  })
  completedDate?: Date;

  @property({
    type: 'number',
    required: false,
  })
  duration?: number; // Duration in minutes

  @property({
    type: 'string',
    required: false,
  })
  chiefComplaint?: string; // Main reason for the assessment

  @property({
    type: 'string',
    required: false,
  })
  diagnosis?: string;

  @property({
    type: 'string',
    required: false,
  })
  treatmentPlan?: string;

  @property({
    type: 'string',
    required: false,
  })
  recommendations?: string;

  @property({
    type: 'object',
    required: false,
  })
  scores?: object; // For storing test scores and results

  @property({
    type: 'string',
    required: false,
  })
  summary?: string; // Overall assessment summary

  @belongsTo(() => Psychologist)
  psychologistId: number;

  @belongsTo(() => Patient)
  patientId: number;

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

  constructor(data?: Partial<Assessment>) {
    super(data);
  }
}

export interface AssessmentRelations {
  psychologist?: Psychologist;
  patient?: Patient;
}

export type AssessmentWithRelations = Assessment & AssessmentRelations;