import {inject} from '@loopback/core';
import {DefaultCrudRepository} from '@loopback/repository';
import {MysqlDataSource} from '../datasources';
import {Psychologist, PsychologistRelations} from '../models';

export class PsychologistRepository extends DefaultCrudRepository<
  Psychologist,
  typeof Psychologist.prototype.id,
  PsychologistRelations
> {
  constructor(
    @inject('datasources.mysql') dataSource: MysqlDataSource,
  ) {
    super(Psychologist, dataSource);
  }
}
