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
import {AssessmentNote} from '../models';
import {AssessmentNoteRepository} from '../repositories';

export class AssessmentNoteController {
  constructor(
    @repository(AssessmentNoteRepository)
    public assessmentNoteRepository : AssessmentNoteRepository,
  ) {}

  @post('/assessment-notes')
  @response(200, {
    description: 'AssessmentNote model instance',
    content: {'application/json': {schema: getModelSchemaRef(AssessmentNote)}},
  })
  async create(
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(AssessmentNote, {
            title: 'NewAssessmentNote',
            exclude: ['id'],
          }),
        },
      },
    })
    assessmentNote: Omit<AssessmentNote, 'id'>,
  ): Promise<AssessmentNote> {
    return this.assessmentNoteRepository.create(assessmentNote);
  }

  @get('/assessment-notes/count')
  @response(200, {
    description: 'AssessmentNote model count',
    content: {'application/json': {schema: CountSchema}},
  })
  async count(
    @param.where(AssessmentNote) where?: Where<AssessmentNote>,
  ): Promise<Count> {
    return this.assessmentNoteRepository.count(where);
  }

  @get('/assessment-notes')
  @response(200, {
    description: 'Array of AssessmentNote model instances',
    content: {
      'application/json': {
        schema: {
          type: 'array',
          items: getModelSchemaRef(AssessmentNote, {includeRelations: true}),
        },
      },
    },
  })
  async find(
    @param.filter(AssessmentNote) filter?: Filter<AssessmentNote>,
  ): Promise<AssessmentNote[]> {
    return this.assessmentNoteRepository.find(filter);
  }

  @get('/assessment-notes/{id}')
  @response(200, {
    description: 'AssessmentNote model instance',
    content: {
      'application/json': {
        schema: getModelSchemaRef(AssessmentNote, {includeRelations: true}),
      },
    },
  })
  async findById(
    @param.path.number('id') id: number,
    @param.filter(AssessmentNote, {exclude: 'where'}) filter?: FilterExcludingWhere<AssessmentNote>
  ): Promise<AssessmentNote> {
    return this.assessmentNoteRepository.findById(id, filter);
  }

  @patch('/assessment-notes/{id}')
  @response(204, {
    description: 'AssessmentNote PATCH success',
  })
  async updateById(
    @param.path.number('id') id: number,
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(AssessmentNote, {partial: true}),
        },
      },
    })
    assessmentNote: AssessmentNote,
  ): Promise<void> {
    await this.assessmentNoteRepository.updateById(id, assessmentNote);
  }

  @put('/assessment-notes/{id}')
  @response(204, {
    description: 'AssessmentNote PUT success',
  })
  async replaceById(
    @param.path.number('id') id: number,
    @requestBody() assessmentNote: AssessmentNote,
  ): Promise<void> {
    await this.assessmentNoteRepository.replaceById(id, assessmentNote);
  }

  @del('/assessment-notes/{id}')
  @response(204, {
    description: 'AssessmentNote DELETE success',
  })
  async deleteById(@param.path.number('id') id: number): Promise<void> {
    await this.assessmentNoteRepository.deleteById(id);
  }
}
