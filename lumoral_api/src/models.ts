import type { Customer, Feedback, Schedule, Session } from '@prisma/client';
import type { UserRecord } from 'firebase-admin/auth';

export type ExtendedDbCustomer = Customer & { schedule: Schedule[] };

export type TreatmentFeedbackResponseModel = number | boolean;
export type CustomerModel = ExtendedDbCustomer & { authProviderData: UserRecord };
export type StatsModel = { customerId: number };
export type TreatmentModel = { id: number | null; date: Date };
export type TreatmentFeedbackModel = Feedback;
export type TreatmentSessionModel = Session;
