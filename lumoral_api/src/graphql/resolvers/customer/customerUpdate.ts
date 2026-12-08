import Joi from 'joi';
import type { Context } from '../../context';
import { UserInputError } from '../../errors.js';
import type { MutationCustomerUpdateArgs, RequireFields } from '../../generated/graphql.js';
import { gqlLanguageCodeToDbMap } from '../../../utils/mappers.js';

const schema = Joi.object({
  email: Joi.string().email({ minDomainSegments: 2 }),
  fullName: Joi.string().min(2),
  deviceSerialNumber: Joi.string().min(2),
  timeZone: Joi.string().pattern(/^[A-Za-z]+\/[A-Za-z_]+$/),
  languageCode: Joi.string(),
});

export default async function customerUpdate(
  _: unknown,
  { input }: RequireFields<MutationCustomerUpdateArgs, 'input'>,
  { customer, dataSources }: Context
) {
  const { fullName, email, deviceSerialNumber, timeZone, languageCode } = input;
  const validationResult = schema.validate(input);
  if (validationResult.error) {
    throw new UserInputError(validationResult.error.message);
  }

  if (Object.values(input).every((value) => value === undefined)) {
    throw new UserInputError('Invalid input, at least one value is required');
  }

  let authProviderData = await dataSources.firebase.getUserById(String(customer?.authProviderId));
  if ([fullName, email].some((value) => value !== undefined)) {
    authProviderData = await dataSources.firebase.updateUser({
      id: authProviderData.uid,
      fullName,
      email,
    });
  }

  const dbCustomer = await dataSources.customer.update({
    id: Number(customer?.id),
    deviceSerialNumber,
    timeZone,
    ...(languageCode && { locale: gqlLanguageCodeToDbMap[languageCode] }),
  });

  return {
    customer: {
      ...dbCustomer,
      authProviderData,
    },
  };
}
