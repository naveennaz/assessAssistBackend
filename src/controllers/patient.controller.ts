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
import {Patient, Assessment} from '../models';
import {PatientRepository, AssessmentRepository} from '../repositories';

export class PatientController {
  constructor(
    @repository(PatientRepository)
    public patientRepository : PatientRepository,
    @repository(AssessmentRepository)
    public assessmentRepository : AssessmentRepository,
  ) {}

  @post('/patients')
  @response(200, {
    description: 'Patient model instance',
    content: {'application/json': {schema: getModelSchemaRef(Patient)}},
  })
  async create(
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(Patient, {
            title: 'NewPatient',
            exclude: ['id'],
          }),
        },
      },
    })
    patient: Omit<Patient, 'id'>,
  ): Promise<Patient> {
    return this.patientRepository.create(patient);
  }

  @get('/patients/count')
  @response(200, {
    description: 'Patient model count',
    content: {'application/json': {schema: CountSchema}},
  })
  async count(
    @param.where(Patient) where?: Where<Patient>,
  ): Promise<Count> {
    return this.patientRepository.count(where);
  }

  @get('/patients')
  @response(200, {
    description: 'Array of Patient model instances',
    content: {
      'application/json': {
        schema: {
          type: 'array',
          items: getModelSchemaRef(Patient, {includeRelations: true}),
        },
      },
    },
  })
  async find(
    @param.filter(Patient) filter?: Filter<Patient>,
  ): Promise<Patient[]> {
    return this.patientRepository.find(filter);
  }

  @get('/patients/{id}')
  @response(200, {
    description: 'Patient model instance',
    content: {
      'application/json': {
        schema: getModelSchemaRef(Patient, {includeRelations: true}),
      },
    },
  })
  async findById(
    @param.path.number('id') id: number,
    @param.filter(Patient, {exclude: 'where'}) filter?: FilterExcludingWhere<Patient>
  ): Promise<Patient> {
    return this.patientRepository.findById(id, filter);
  }

  @get('/patients/{id}/summary')
  @response(200, {
    description: 'Patient assessment summary',
    content: {
      'application/json': {
        schema: {
          type: 'object',
          properties: {
            patient: {type: 'object'},
            totalAssessments: {type: 'number'},
            assessments: {type: 'array'},
          },
        },
      },
    },
  })
  async getPatientSummary(
    @param.path.number('id') id: number,
  ): Promise<object> {
    const patient = await this.patientRepository.findById(id, {
      include: [{relation: 'psychologist'}],
    });

    // Get assessments for this patient
    const assessments = await this.assessmentRepository.find({
      where: {patientId: id},
    });

    const completedAssessments = assessments.filter(a => a.status === 'completed');

    return {
      patient: {
        id: patient.id,
        name: `${patient.firstName} ${patient.lastName}`,
        dateOfBirth: patient.dateOfBirth,
        gender: patient.gender,
        email: patient.email,
        phone: patient.phone,
        psychologist: patient.psychologist,
      },
      totalAssessments: assessments.length,
      completedAssessments: completedAssessments.length,
      assessments: assessments.map(assessment => ({
        id: assessment.id,
        title: assessment.title,
        assessmentType: assessment.assessmentType,
        status: assessment.status,
        scheduledDate: assessment.scheduledDate,
        completedDate: assessment.completedDate,
        diagnosis: assessment.diagnosis,
        summary: assessment.summary,
      })),
    };
  }

  @patch('/patients/{id}')
  @response(204, {
    description: 'Patient PATCH success',
  })
  async updateById(
    @param.path.number('id') id: number,
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(Patient, {partial: true}),
        },
      },
    })
    patient: Patient,
  ): Promise<void> {
    await this.patientRepository.updateById(id, patient);
  }

  @put('/patients/{id}')
  @response(204, {
    description: 'Patient PUT success',
  })
  async replaceById(
    @param.path.number('id') id: number,
    @requestBody() patient: Patient,
  ): Promise<void> {
    await this.patientRepository.replaceById(id, patient);
  }

  @del('/patients/{id}')
  @response(204, {
    description: 'Patient DELETE success',
  })
  async deleteById(@param.path.number('id') id: number): Promise<void> {
    await this.patientRepository.deleteById(id);
  }
}
