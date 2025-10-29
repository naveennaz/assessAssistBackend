import {Entity, model, property, belongsTo} from '@loopback/repository';
import {Assessment} from './assessment.model';

@model({settings: {strict: false, mysql: {table: 'questions'}}})
export class Question extends Entity {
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
  questionText: string;

  @property({
    type: 'string',
    required: true,
    jsonSchema: {
      enum: ['multiple_choice', 'single_select', 'multi_select', 'descriptive', 'rating_scale', 'yes_no'],
    },
  })
  questionType: string;

  @property({
    type: 'array',
    itemType: 'string',
    required: false,
  })
  options?: string[]; // For multiple_choice, single_select, multi_select

  @property({
    type: 'number',
    required: false,
  })
  minRating?: number; // For rating_scale

  @property({
    type: 'number',
    required: false,
  })
  maxRating?: number; // For rating_scale

  @property({
    type: 'string',
    required: false,
  })
  category?: string; // e.g., "Anxiety", "Depression", "Cognitive"

  @property({
    type: 'number',
    required: false,
    default: 0,
  })
  orderIndex?: number;

  @property({
    type: 'boolean',
    default: false,
  })
  isRequired?: boolean;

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

  constructor(data?: Partial<Question>) {
    super(data);
  }
}

export interface QuestionRelations {
  assessment?: Assessment;
}

export type QuestionWithRelations = Question & QuestionRelations;
