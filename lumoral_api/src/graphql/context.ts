import type { ExpressContextFunctionArgument } from '@as-integrations/express5';
import type { ExtendedDbCustomer } from '../models';
import { type DataSources, initializeDataSources } from './datasources/index.js';
import type { DecodedIdToken } from 'firebase-admin/auth';

export type Context = {
  dataSources: DataSources;
  customer: (ExtendedDbCustomer & { decodedIdToken: DecodedIdToken }) | null;
};

export type ContextParams = {
  req: ExpressContextFunctionArgument['req'];
};

export async function getCustomerFromReq(
  req: ContextParams['req'],
  dataSources: DataSources
): Promise<Context['customer']> {
  const bearerToken = req.headers.authorization ?? null;
  if (bearerToken === null) {
    return null;
  }

  const decodedIdToken = await dataSources.firebase.getDecodedIdToken(bearerToken);
  if (decodedIdToken === null) {
    return null;
  }

  const customer = await dataSources.customer.findByAuthProviderId(decodedIdToken.uid);
  if (customer === null) {
    return null;
  }

  return { ...customer, decodedIdToken };
}

export async function getContext({ req }: ContextParams): Promise<Context> {
  const dataSources = initializeDataSources();
  const customer = await getCustomerFromReq(req, dataSources);

  return {
    dataSources,
    customer,
  };
}
