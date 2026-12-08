import type { Context } from '../../context';
import type { Resolvers } from '../../generated/graphql.js';
import scheduleRecommendations from './scheduleRecommendations.js';
import reschedule from './reschedule.js';
import scheduleUpsert from './scheduleUpsert.js';

const resolver: Resolvers<Context> = {
  Query: {
    scheduleRecommendations,
  },
  Mutation: {
    reschedule,
    scheduleUpsert,
  },
};

export default resolver;
