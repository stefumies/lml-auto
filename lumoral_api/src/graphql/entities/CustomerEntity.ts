import type {
  CustomerResolvers,
  CustomerTreatmentsArgs,
  RequireFields,
} from '../generated/graphql.js';
import type { Context } from '../context';
import type { CustomerModel } from '../../models';
import { dbLanguageCodeToGqlMap, mapDbScheduleToGql } from '../../utils/mappers.js';

export default class CustomerEntity implements CustomerResolvers<Context, CustomerModel> {
  constructor() {}

  id({ id }: CustomerModel) {
    return id.toString();
  }

  authProviderId({ authProviderId }: CustomerModel) {
    return authProviderId;
  }

  async deviceSerialNumber({ id }: CustomerModel, _: unknown, { dataSources }: Context) {
    const { deviceSerialNumber } = await dataSources.customer.findById(id);
    return deviceSerialNumber;
  }

  email({ authProviderData }: CustomerModel) {
    return String(authProviderData.email);
  }

  fullName({ authProviderData }: CustomerModel) {
    return String(authProviderData.displayName);
  }

  async reasonOfPurchase({ id }: CustomerModel, _: unknown, { dataSources }: Context) {
    const { reasonOfPurchase } = await dataSources.customer.findById(id);
    return reasonOfPurchase;
  }

  async schedule({ schedule }: CustomerModel, __: unknown) {
    return {
      daysWithTime: schedule.map((dbSchedule) => mapDbScheduleToGql(dbSchedule)),
    };
  }

  languageCode({ locale }: CustomerModel) {
    return dbLanguageCodeToGqlMap[locale];
  }

  timeZone({ timeZone }: CustomerModel) {
    return timeZone;
  }

  async latestDoneTreatment({ id }: CustomerModel, __: unknown, { dataSources }: Context) {
    return dataSources.treatment.findLatestDoneTreatment(id);
  }

  async treatments(
    { id }: CustomerModel,
    { input }: RequireFields<CustomerTreatmentsArgs, 'input'>,
    { dataSources }: Context
  ) {
    // each treatment is resolved by TreatmentEntity
    return await dataSources.treatment.findByRange(id, input.from, input.to);
  }

  async stats({ id }: CustomerModel) {
    // resolved by StatsEntity
    return { customerId: id };
  }
}
