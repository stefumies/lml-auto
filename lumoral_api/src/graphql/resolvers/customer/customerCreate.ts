import type { Context } from '../../context';
import {
  LanguageCode,
  type MutationCustomerCreateArgs,
  type RequireFields,
} from '../../generated/graphql.js';
import { UserInputError } from '../../errors.js';
import Joi from 'joi';
import { gqlLanguageCodeToDbMap } from '../../../utils/mappers.js';

const schema = Joi.object({
  email: Joi.string().email({ minDomainSegments: 2 }).required(),
  fullName: Joi.string().min(2).required(),
  password: Joi.string().min(6).required(),
  deviceSerialNumber: Joi.string().allow(''),
  timeZone: Joi.string()
    .pattern(/^[A-Za-z]+\/[A-Za-z_]+$/)
    .required(),
  reasonOfPurchase: Joi.array().items(Joi.string()),
  acceptsMarketing: Joi.boolean(),
  agreedsTermsAndConditions: Joi.boolean(),
  languageCode: Joi.string(),
});

export default async function customerCreate(
  _: unknown,
  { input }: RequireFields<MutationCustomerCreateArgs, 'input'>,
  { dataSources }: Context
) {
  const {
    email,
    fullName,
    password,
    deviceSerialNumber,
    reasonOfPurchase,
    acceptsMarketing,
    agreedsTermsAndConditions,
    timeZone,
    languageCode = LanguageCode.En,
  } = input;

  const validationResult = schema.validate(input);
  if (validationResult.error) {
    throw new UserInputError(validationResult.error.message);
  }

  const existingFirebaseUser = await dataSources.firebase.getUserByEmail(email);
  if (existingFirebaseUser) {
    throw new UserInputError('Email already exists');
  }

  // Creates firebase user
  const authProviderData = await dataSources.firebase.createUser({
    email,
    password,
    fullName,
  });

  // The DB will store the shopify customer id as reference and some extra information
  const dbCustomer = await dataSources.customer.create({
    authProviderId: authProviderData.uid,
    acceptsMarketing,
    agreedsTermsAndConditions,
    deviceSerialNumber,
    reasonOfPurchase,
    timeZone,
    locale: gqlLanguageCodeToDbMap[languageCode!],
    ...(agreedsTermsAndConditions && {
      agreedsTermsAndConditionsAt: new Date(),
    }),
    ...(acceptsMarketing && {
      acceptsMarketingAt: new Date(),
    }),
  });

  return {
    customer: {
      ...dbCustomer,
      authProviderData,
    },
  };
}
