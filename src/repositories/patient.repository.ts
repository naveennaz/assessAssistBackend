import {inject, Getter} from '@loopback/core';
import {DefaultCrudRepository, repository, BelongsToAccessor} from '@loopback/repository';
import {MysqlDataSource} from '../datasources';
import {Patient, PatientRelations, Psychologist} from '../models';
import {PsychologistRepository} from './psychologist.repository';

export class PatientRepository extends DefaultCrudRepository<
  Patient,
  typeof Patient.prototype.id,
  PatientRelations
> {

  public readonly psychologist: BelongsToAccessor<Psychologist, typeof Patient.prototype.id>;

  constructor(
    @inject('datasources.mysql') dataSource: MysqlDataSource,
    @repository.getter('PsychologistRepository') protected psychologistRepositoryGetter: Getter<PsychologistRepository>,
  ) {
    super(Patient, dataSource);
    this.psychologist = this.createBelongsToAccessorFor('psychologist', psychologistRepositoryGetter,);
    this.registerInclusionResolver('psychologist', this.psychologist.inclusionResolver);
  }
}
