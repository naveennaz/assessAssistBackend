import {Entity, model, property, belongsTo} from '@loopback/repository';
import {Question} from './question.model';
import {Assessment} from './assessment.model';

@model({settings: {strict: false, mysql: {table: 'responses'}}})
export class Response extends Entity {
  @property({
    type: 'number',
    id: true,
    generated: true,
  })
  id?: number;

  @property({
    type: 'string',
    required: false,
  })
  textResponse?: string; // For descriptive answers

  @property({
    type: 'string',
    required: false,
  })
  selectedOption?: string; // For single_select, multiple_choice, yes_no

  @property({
    type: 'array',
    itemType: 'string',
    required: false,
  })
  selectedOptions?: string[]; // For multi_select

  @property({
    type: 'number',
    required: false,
  })
  ratingValue?: number; // For rating_scale

  @belongsTo(() => Question)
  questionId: number;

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

  constructor(data?: Partial<Response>) {
    super(data);
  }
}

export interface ResponseRelations {
  question?: Question;
  assessment?: Assessment;
}

export type ResponseWithRelations = Response & ResponseRelations;
