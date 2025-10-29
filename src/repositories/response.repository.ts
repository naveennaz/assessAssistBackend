import {inject, Getter} from '@loopback/core';
import {DefaultCrudRepository, repository, BelongsToAccessor} from '@loopback/repository';
import {MysqlDataSource} from '../datasources';
import {Response, ResponseRelations, Question, Assessment} from '../models';
import {QuestionRepository} from './question.repository';
import {AssessmentRepository} from './assessment.repository';

export class ResponseRepository extends DefaultCrudRepository<
  Response,
  typeof Response.prototype.id,
  ResponseRelations
> {

  public readonly question: BelongsToAccessor<Question, typeof Response.prototype.id>;

  public readonly assessment: BelongsToAccessor<Assessment, typeof Response.prototype.id>;

  constructor(
    @inject('datasources.mysql') dataSource: MysqlDataSource,
    @repository.getter('QuestionRepository') protected questionRepositoryGetter: Getter<QuestionRepository>,
    @repository.getter('AssessmentRepository') protected assessmentRepositoryGetter: Getter<AssessmentRepository>,
  ) {
    super(Response, dataSource);
    this.assessment = this.createBelongsToAccessorFor('assessment', assessmentRepositoryGetter,);
    this.registerInclusionResolver('assessment', this.assessment.inclusionResolver);
    this.question = this.createBelongsToAccessorFor('question', questionRepositoryGetter,);
    this.registerInclusionResolver('question', this.question.inclusionResolver);
  }
}
