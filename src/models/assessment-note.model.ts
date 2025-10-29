import {Entity, model, property, belongsTo} from '@loopback/repository';
import {Assessment} from './assessment.model';

@model({settings: {strict: false, mysql: {table: 'assessment_notes'}}})
export class AssessmentNote extends Entity {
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
    required: true,
  })
  content: string;

  @property({
    type: 'string',
    required: false,
    jsonSchema: {
      enum: ['observation', 'diagnosis', 'treatment', 'progress', 'general'],
    },
    default: 'general',
  })
  noteType?: string;

  @property({
    type: 'boolean',
    default: false,
  })
  isConfidential?: boolean;

  @belongsTo(() => Assessment)
  assessmentId: number;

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

  constructor(data?: Partial<AssessmentNote>) {
    super(data);
  }
}

export interface AssessmentNoteRelations {
  assessment?: Assessment;
}

export type AssessmentNoteWithRelations = AssessmentNote & AssessmentNoteRelations;
