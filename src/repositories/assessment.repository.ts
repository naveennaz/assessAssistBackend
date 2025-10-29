import {inject, Getter} from '@loopback/core';
import {DefaultCrudRepository, repository, BelongsToAccessor} from '@loopback/repository';
import {MysqlDataSource} from '../datasources';
import {Assessment, AssessmentRelations, Psychologist, Patient} from '../models';
import {PsychologistRepository} from './psychologist.repository';
import {PatientRepository} from './patient.repository';

export class AssessmentRepository extends DefaultCrudRepository<
  Assessment,
  typeof Assessment.prototype.id,
  AssessmentRelations
> {

  public readonly psychologist: BelongsToAccessor<Psychologist, typeof Assessment.prototype.id>;

  public readonly patient: BelongsToAccessor<Patient, typeof Assessment.prototype.id>;

  constructor(
    @inject('datasources.mysql') dataSource: MysqlDataSource,
    @repository.getter('PsychologistRepository') protected psychologistRepositoryGetter: Getter<PsychologistRepository>,
    @repository.getter('PatientRepository') protected patientRepositoryGetter: Getter<PatientRepository>,
  ) {
    super(Assessment, dataSource);
    this.patient = this.createBelongsToAccessorFor('patient', patientRepositoryGetter,);
    this.registerInclusionResolver('patient', this.patient.inclusionResolver);
    this.psychologist = this.createBelongsToAccessorFor('psychologist', psychologistRepositoryGetter,);
    this.registerInclusionResolver('psychologist', this.psychologist.inclusionResolver);
  }
}
