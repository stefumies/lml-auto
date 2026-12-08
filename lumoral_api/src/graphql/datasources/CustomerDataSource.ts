import DataLoader from 'dataloader';
import type { Customer, Locale, Schedule } from '@prisma/client';
import prisma from '../../db/prisma.js';
import { InputMaybe } from '../generated/graphql.js';

type CreateDBUserInput = {
  authProviderId: string;
  acceptsMarketing: boolean;
  acceptsMarketingAt?: Date;
  agreedsTermsAndConditions: boolean;
  agreedsTermsAndConditionAt?: Date;
  deviceSerialNumber?: InputMaybe<string>;
  reasonOfPurchase: string[];
  timeZone: string;
  locale: Locale;
};

type UpdateDBUserInput = {
  id: number;
  deviceSerialNumber?: InputMaybe<string>;
  timeZone?: InputMaybe<string>;
  locale?: Locale;
};

type CustomerWithSchedule = Customer & { schedule: Schedule[] };

export default class CustomerDataSource {
  private readonly batchCustomers = new DataLoader<number, CustomerWithSchedule>(async (ids) => {
    const customerList = await prisma.customer.findMany({
      where: { id: { in: [...ids] } },
      include: {
        schedule: true,
      },
    });
    const customerIdToCustomerMap = Object.fromEntries(
      customerList.map((customer) => [customer.id, customer])
    );
    return ids.map((id) => customerIdToCustomerMap[id]);
  });

  constructor() {}

  async create(input: CreateDBUserInput) {
    return await prisma.customer.create({
      data: input,
      include: {
        schedule: true,
      },
    });
  }

  async update(input: UpdateDBUserInput) {
    const { id, deviceSerialNumber, timeZone, locale } = input;
    return await prisma.customer.update({
      where: {
        id,
      },
      data: {
        ...(deviceSerialNumber && { deviceSerialNumber }),
        ...(timeZone && { timeZone }),
        ...(locale && { locale }),
      },
      include: {
        schedule: true,
      },
    });
  }

  async delete(id: number) {
    return await prisma.customer.delete({ where: { id } });
  }

  async findByAuthProviderId(authProviderId: string) {
    return await prisma.customer.findUnique({
      where: { authProviderId },
      include: {
        schedule: true,
      },
    });
  }

  async findById(customerId: number) {
    return this.batchCustomers.load(customerId);
  }
}
