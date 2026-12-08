import type { TreatmentSessionModel } from '../../models';
import type { Context } from '../context';
import type { TreatmentSessionResolvers } from '../generated/graphql.js';

export default class TreatmentSessionEntity
  implements TreatmentSessionResolvers<Context, TreatmentSessionModel>
{
  constructor() {}

  id({ id }: TreatmentSessionModel) {
    return id.toString();
  }

  startedAt({ startedAt }: TreatmentSessionModel) {
    return startedAt;
  }

  finishedAt({ finishedAt }: TreatmentSessionModel) {
    return finishedAt;
  }
}
