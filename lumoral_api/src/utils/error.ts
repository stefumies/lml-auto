import type { GraphQLFormattedError } from 'graphql';
import { ApolloServerErrorCode } from '@apollo/server/errors';
import logger from '../logger.js';

export function formatError(
  formattedError: GraphQLFormattedError,
  _error: unknown
): GraphQLFormattedError {
  const isServerError =
    formattedError.extensions?.code === ApolloServerErrorCode.INTERNAL_SERVER_ERROR;

  logger.error(formattedError);
  if (isServerError) {
    return {
      ...formattedError,
      message: 'Oops, something went wrong.',
    };
  }

  return formattedError;
}
