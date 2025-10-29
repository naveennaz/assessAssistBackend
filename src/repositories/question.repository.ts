import {inject, Getter} from '@loopback/core';
import {DefaultCrudRepository, repository, BelongsToAccessor} from '@loopback/repository';
import {MysqlDataSource} from '../datasources';
import {Question, QuestionRelations, Assessment} from '../models';
import {AssessmentRepository} from './assessment.repository';

export class QuestionRepository extends DefaultCrudRepository<
  Question,
  typeof Question.prototype.id,
  QuestionRelations
> {

  public readonly assessment: BelongsToAccessor<Assessment, typeof Question.prototype.id>;

  constructor(
    @inject('datasources.mysql') dataSource: MysqlDataSource,
    @repository.getter('AssessmentRepository') protected assessmentRepositoryGetter: Getter<AssessmentRepository>,
  ) {
    super(Question, dataSource);
    this.assessment = this.createBelongsToAccessorFor('assessment', assessmentRepositoryGetter,);
    this.registerInclusionResolver('assessment', this.assessment.inclusionResolver);
  }
}
