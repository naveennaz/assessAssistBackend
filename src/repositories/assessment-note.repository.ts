import {inject, Getter} from '@loopback/core';
import {DefaultCrudRepository, repository, BelongsToAccessor} from '@loopback/repository';
import {MysqlDataSource} from '../datasources';
import {AssessmentNote, AssessmentNoteRelations, Assessment} from '../models';
import {AssessmentRepository} from './assessment.repository';

export class AssessmentNoteRepository extends DefaultCrudRepository<
  AssessmentNote,
  typeof AssessmentNote.prototype.id,
  AssessmentNoteRelations
> {

  public readonly assessment: BelongsToAccessor<Assessment, typeof AssessmentNote.prototype.id>;

  constructor(
    @inject('datasources.mysql') dataSource: MysqlDataSource,
    @repository.getter('AssessmentRepository') protected assessmentRepositoryGetter: Getter<AssessmentRepository>,
  ) {
    super(AssessmentNote, dataSource);
    this.assessment = this.createBelongsToAccessorFor('assessment', assessmentRepositoryGetter,);
    this.registerInclusionResolver('assessment', this.assessment.inclusionResolver);
  }
}
