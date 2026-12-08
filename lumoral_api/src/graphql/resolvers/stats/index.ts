import type { Context } from '../../context';
import type { Resolvers } from '../../generated/graphql.js';
import StatsEntity from '../../entities/StatsEntity.js';

const resolver: Resolvers<Context> = {
  Stats: new StatsEntity(),
};

export default resolver;
