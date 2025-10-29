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
import {Psychologist} from '../models';
import {PsychologistRepository} from '../repositories';

export class PsychologistController {
  constructor(
    @repository(PsychologistRepository)
    public psychologistRepository : PsychologistRepository,
  ) {}

  @post('/psychologists')
  @response(200, {
    description: 'Psychologist model instance',
    content: {'application/json': {schema: getModelSchemaRef(Psychologist)}},
  })
  async create(
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(Psychologist, {
            title: 'NewPsychologist',
            exclude: ['id'],
          }),
        },
      },
    })
    psychologist: Omit<Psychologist, 'id'>,
  ): Promise<Psychologist> {
    return this.psychologistRepository.create(psychologist);
  }

  @get('/psychologists/count')
  @response(200, {
    description: 'Psychologist model count',
    content: {'application/json': {schema: CountSchema}},
  })
  async count(
    @param.where(Psychologist) where?: Where<Psychologist>,
  ): Promise<Count> {
    return this.psychologistRepository.count(where);
  }

  @get('/psychologists')
  @response(200, {
    description: 'Array of Psychologist model instances',
    content: {
      'application/json': {
        schema: {
          type: 'array',
          items: getModelSchemaRef(Psychologist, {includeRelations: true}),
        },
      },
    },
  })
  async find(
    @param.filter(Psychologist) filter?: Filter<Psychologist>,
  ): Promise<Psychologist[]> {
    return this.psychologistRepository.find(filter);
  }

  @patch('/psychologists')
  @response(200, {
    description: 'Psychologist PATCH success count',
    content: {'application/json': {schema: CountSchema}},
  })
  async updateAll(
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(Psychologist, {partial: true}),
        },
      },
    })
    psychologist: Psychologist,
    @param.where(Psychologist) where?: Where<Psychologist>,
  ): Promise<Count> {
    return this.psychologistRepository.updateAll(psychologist, where);
  }

  @get('/psychologists/{id}')
  @response(200, {
    description: 'Psychologist model instance',
    content: {
      'application/json': {
        schema: getModelSchemaRef(Psychologist, {includeRelations: true}),
      },
    },
  })
  async findById(
    @param.path.number('id') id: number,
    @param.filter(Psychologist, {exclude: 'where'}) filter?: FilterExcludingWhere<Psychologist>
  ): Promise<Psychologist> {
    return this.psychologistRepository.findById(id, filter);
  }

  @patch('/psychologists/{id}')
  @response(204, {
    description: 'Psychologist PATCH success',
  })
  async updateById(
    @param.path.number('id') id: number,
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(Psychologist, {partial: true}),
        },
      },
    })
    psychologist: Psychologist,
  ): Promise<void> {
    await this.psychologistRepository.updateById(id, psychologist);
  }

  @put('/psychologists/{id}')
  @response(204, {
    description: 'Psychologist PUT success',
  })
  async replaceById(
    @param.path.number('id') id: number,
    @requestBody() psychologist: Psychologist,
  ): Promise<void> {
    await this.psychologistRepository.replaceById(id, psychologist);
  }

  @del('/psychologists/{id}')
  @response(204, {
    description: 'Psychologist DELETE success',
  })
  async deleteById(@param.path.number('id') id: number): Promise<void> {
    await this.psychologistRepository.deleteById(id);
  }
}
