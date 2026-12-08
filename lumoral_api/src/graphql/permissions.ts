import { allow, rule, shield } from 'graphql-shield';
import config from '../config.js';
import type { Context } from './context.js';
import { AuthenticationError } from './errors.js';

const isAuthenticated = rule()(
  async (_parent: unknown, _args: unknown, ctx: Context, _info: unknown) => {
    if (ctx.customer === null) {
      return new AuthenticationError('You must be logged in.');
    }
    return true;
  }
);

const permissions = shield(
  {
    Query: {
      customer: isAuthenticated,
      scheduleRecommendations: isAuthenticated,
      treatmentFeedbackQuestions: isAuthenticated,
    },
    Mutation: {
      customerCreate: allow,
      customerUpdate: isAuthenticated,
      customerDelete: isAuthenticated,
      reschedule: isAuthenticated,
      scheduleUpsert: isAuthenticated,
      treatmentUpsert: isAuthenticated,
    },
  },
  config.isProd
    ? {
        allowExternalErrors: true,
      }
    : {
        debug: true,
      }
);

export default permissions;
