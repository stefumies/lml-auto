import { TreatmentState, type TreatmentResolvers } from '../generated/graphql.js';
import type { Context } from '../context.js';
import type { TreatmentModel } from '../../models';

export default class TreatmentEntity implements TreatmentResolvers<Context, TreatmentModel> {
  constructor() {}

  date({ date }: TreatmentModel) {
    return date;
  }

  async state({ id }: TreatmentModel, _: unknown, { dataSources }: Context) {
    if (!id) {
      return TreatmentState.FutureTreatment;
    }
    const session = await dataSources.treatment.findLatestSession(id);
    return session ? TreatmentState.Done : TreatmentState.Missed;
  }

  async session({ id }: TreatmentModel, _: unknown, { dataSources }: Context) {
    return id ? await dataSources.treatment.findLatestSession(id) : null;
  }

  async feedback({ id }: TreatmentModel, _: unknown, { dataSources }: Context) {
    return id ? await dataSources.treatment.findFeedback(id) : [];
  }
}
