import { TreatmentFeedbackResponseModel } from '../../models';
import { GraphQLResolveInfo, GraphQLScalarType, GraphQLScalarTypeConfig } from 'graphql';
import { CustomerModel, StatsModel, TreatmentModel, TreatmentFeedbackModel, TreatmentSessionModel } from '../../models';
import { Context } from '../context';
export type Maybe<T> = T | null;
export type InputMaybe<T> = Maybe<T>;
export type Exact<T extends { [key: string]: unknown }> = { [K in keyof T]: T[K] };
export type MakeOptional<T, K extends keyof T> = Omit<T, K> & { [SubKey in K]?: Maybe<T[SubKey]> };
export type MakeMaybe<T, K extends keyof T> = Omit<T, K> & { [SubKey in K]: Maybe<T[SubKey]> };
export type MakeEmpty<T extends { [key: string]: unknown }, K extends keyof T> = { [_ in K]?: never };
export type Incremental<T> = T | { [P in keyof T]?: P extends ' $fragmentName' | '__typename' ? T[P] : never };
export type Omit<T, K extends keyof T> = Pick<T, Exclude<keyof T, K>>;
export type RequireFields<T, K extends keyof T> = Omit<T, K> & { [P in K]-?: NonNullable<T[P]> };
/** All built-in and custom scalars, mapped to their actual values */
export type Scalars = {
  ID: { input: string; output: string; }
  String: { input: string; output: string; }
  Boolean: { input: boolean; output: boolean; }
  Int: { input: number; output: number; }
  Float: { input: number; output: number; }
  Date: { input: Date; output: Date; }
  TreatmentFeedbackResponse: { input: TreatmentFeedbackResponseModel; output: TreatmentFeedbackResponseModel; }
};

export type Customer = {
  __typename?: 'Customer';
  authProviderId: Scalars['ID']['output'];
  deviceSerialNumber?: Maybe<Scalars['String']['output']>;
  email: Scalars['String']['output'];
  fullName: Scalars['String']['output'];
  id: Scalars['ID']['output'];
  languageCode: LanguageCode;
  latestDoneTreatment?: Maybe<Treatment>;
  reasonOfPurchase: Array<Scalars['String']['output']>;
  schedule?: Maybe<Schedule>;
  stats: Stats;
  timeZone: Scalars['String']['output'];
  treatments: Array<Treatment>;
};


export type CustomerTreatmentsArgs = {
  input: TreatmentDateRangeInput;
};

export type CustomerAccessToken = {
  __typename?: 'CustomerAccessToken';
  accessToken: Scalars['String']['output'];
  expiresAt: Scalars['Date']['output'];
};

export type CustomerAccessTokenCreatePayload = {
  __typename?: 'CustomerAccessTokenCreatePayload';
  customerAccessToken: CustomerAccessToken;
};

export type CustomerCreateInput = {
  acceptsMarketing: Scalars['Boolean']['input'];
  agreedsTermsAndConditions: Scalars['Boolean']['input'];
  deviceSerialNumber?: InputMaybe<Scalars['String']['input']>;
  email: Scalars['String']['input'];
  fullName: Scalars['String']['input'];
  languageCode?: InputMaybe<LanguageCode>;
  password: Scalars['String']['input'];
  reasonOfPurchase: Array<Scalars['String']['input']>;
  timeZone: Scalars['String']['input'];
};

export type CustomerCreatePayload = {
  __typename?: 'CustomerCreatePayload';
  customer: Customer;
};

export type CustomerDeleteInput = {
  authProviderId: Scalars['ID']['input'];
};

export type CustomerDeletePayload = {
  __typename?: 'CustomerDeletePayload';
  id: Scalars['ID']['output'];
};

export type CustomerUpdateInput = {
  deviceSerialNumber?: InputMaybe<Scalars['String']['input']>;
  email?: InputMaybe<Scalars['String']['input']>;
  fullName?: InputMaybe<Scalars['String']['input']>;
  languageCode?: InputMaybe<LanguageCode>;
  timeZone?: InputMaybe<Scalars['String']['input']>;
};

export type CustomerUpdatePayload = {
  __typename?: 'CustomerUpdatePayload';
  customer: Customer;
};

export type FeedbackStat = {
  __typename?: 'FeedbackStat';
  color: Scalars['String']['output'];
  feedback: Array<FeedbackStatValue>;
  tag: Scalars['String']['output'];
};

export type FeedbackStatInput = {
  last: Scalars['Int']['input'];
};

export type FeedbackStatValue = {
  __typename?: 'FeedbackStatValue';
  date: Scalars['Date']['output'];
  response: Scalars['TreatmentFeedbackResponse']['output'];
};

export enum LanguageCode {
  /** English. */
  En = 'EN',
  /** Finnish. */
  Fi = 'FI',
  /** Swedish. */
  Sv = 'SV'
}

export type Mutation = {
  __typename?: 'Mutation';
  customerCreate: CustomerCreatePayload;
  customerDelete: CustomerDeletePayload;
  customerUpdate: CustomerUpdatePayload;
  reschedule: ReschedulePayload;
  scheduleUpsert: ScheduleUpsertPayload;
  treatmentUpsert: TreatmentUpsertPayload;
};


export type MutationCustomerCreateArgs = {
  input: CustomerCreateInput;
};


export type MutationCustomerDeleteArgs = {
  input: CustomerDeleteInput;
};


export type MutationCustomerUpdateArgs = {
  input: CustomerUpdateInput;
};


export type MutationRescheduleArgs = {
  input: RescheduleInput;
};


export type MutationScheduleUpsertArgs = {
  input: ScheduleUpsertInput;
};


export type MutationTreatmentUpsertArgs = {
  input: TreatmentUpsertInput;
};

export type Query = {
  __typename?: 'Query';
  customer: Customer;
  scheduleRecommendations: Array<ScheduleRecommendation>;
  treatmentFeedbackQuestions: Array<TreatmentFeedbackQuestion>;
};

export type Reschedule = {
  __typename?: 'Reschedule';
  currentDate: Scalars['Date']['output'];
  id: Scalars['ID']['output'];
  oldDate: Scalars['Date']['output'];
};

export type RescheduleInput = {
  currentDate: Scalars['Date']['input'];
  newDate: Scalars['Date']['input'];
};

export type ReschedulePayload = {
  __typename?: 'ReschedulePayload';
  reschedule: Reschedule;
};

export type Schedule = {
  __typename?: 'Schedule';
  daysWithTime: Array<ScheduleDayWithTime>;
};

export type ScheduleDayWithTime = {
  __typename?: 'ScheduleDayWithTime';
  dayOfWeek: Scalars['Int']['output'];
  hour: Scalars['Int']['output'];
  minute: Scalars['Int']['output'];
};

export type ScheduleDayWithTimeInput = {
  dayOfWeek: Scalars['Int']['input'];
  hour: Scalars['Int']['input'];
  minute: Scalars['Int']['input'];
};

export type ScheduleRecommendation = {
  __typename?: 'ScheduleRecommendation';
  daysWithTime: Array<ScheduleDayWithTime>;
  id: Scalars['ID']['output'];
  title: Scalars['String']['output'];
};

export type ScheduleUpsertInput = {
  schedule: Array<ScheduleDayWithTimeInput>;
};

export type ScheduleUpsertPayload = {
  __typename?: 'ScheduleUpsertPayload';
  schedule: Schedule;
};

export type SessionCountStat = {
  __typename?: 'SessionCountStat';
  last12Months: Scalars['Int']['output'];
  last30Days: Scalars['Int']['output'];
  totalSessions: Scalars['Int']['output'];
};

export type SessionStreakStat = {
  __typename?: 'SessionStreakStat';
  weeks: Scalars['Int']['output'];
};

export type SessionWeeklyStat = {
  __typename?: 'SessionWeeklyStat';
  totalSessions: Scalars['Int']['output'];
  week: Scalars['Int']['output'];
  year: Scalars['Int']['output'];
};

export type SessionWeeklyStatInput = {
  lastWeeks: Scalars['Int']['input'];
};

export type Stats = {
  __typename?: 'Stats';
  feedback: Array<FeedbackStat>;
  sessionCount: SessionCountStat;
  sessionStreak: SessionStreakStat;
  sessionsPerWeek: Array<SessionWeeklyStat>;
};


export type StatsFeedbackArgs = {
  input: FeedbackStatInput;
};


export type StatsSessionsPerWeekArgs = {
  input: SessionWeeklyStatInput;
};

export type Treatment = {
  __typename?: 'Treatment';
  date: Scalars['Date']['output'];
  feedback: Array<TreatmentFeedback>;
  session?: Maybe<TreatmentSession>;
  state: TreatmentState;
};

export type TreatmentDateRangeInput = {
  from: Scalars['Date']['input'];
  to: Scalars['Date']['input'];
};

export type TreatmentFeedback = {
  __typename?: 'TreatmentFeedback';
  id: Scalars['ID']['output'];
  question: TreatmentFeedbackQuestion;
  response: Scalars['TreatmentFeedbackResponse']['output'];
};

export type TreatmentFeedbackInput = {
  questionId: Scalars['ID']['input'];
  response: Scalars['TreatmentFeedbackResponse']['input'];
};

export type TreatmentFeedbackQuestion = {
  __typename?: 'TreatmentFeedbackQuestion';
  expectedType: TreatmentFeedbackQuestionExpectedType;
  id: Scalars['ID']['output'];
  text: Scalars['String']['output'];
};

export enum TreatmentFeedbackQuestionExpectedType {
  Boolean = 'BOOLEAN',
  Integer = 'INTEGER'
}

export type TreatmentSession = {
  __typename?: 'TreatmentSession';
  finishedAt?: Maybe<Scalars['Date']['output']>;
  id: Scalars['ID']['output'];
  startedAt: Scalars['Date']['output'];
};

export type TreatmentSessionInput = {
  finishedAt: Scalars['Date']['input'];
  id?: InputMaybe<Scalars['ID']['input']>;
  startedAt: Scalars['Date']['input'];
};

export enum TreatmentState {
  Done = 'DONE',
  FutureTreatment = 'FUTURE_TREATMENT',
  Missed = 'MISSED'
}

export type TreatmentUpsertInput = {
  date: Scalars['Date']['input'];
  feedback?: InputMaybe<Array<TreatmentFeedbackInput>>;
  session?: InputMaybe<TreatmentSessionInput>;
};

export type TreatmentUpsertPayload = {
  __typename?: 'TreatmentUpsertPayload';
  treatment: Treatment;
};



export type ResolverTypeWrapper<T> = Promise<T> | T;


export type ResolverWithResolve<TResult, TParent, TContext, TArgs> = {
  resolve: ResolverFn<TResult, TParent, TContext, TArgs>;
};
export type Resolver<TResult, TParent = {}, TContext = {}, TArgs = {}> = ResolverFn<TResult, TParent, TContext, TArgs> | ResolverWithResolve<TResult, TParent, TContext, TArgs>;

export type ResolverFn<TResult, TParent, TContext, TArgs> = (
  parent: TParent,
  args: TArgs,
  context: TContext,
  info: GraphQLResolveInfo
) => Promise<TResult> | TResult;

export type SubscriptionSubscribeFn<TResult, TParent, TContext, TArgs> = (
  parent: TParent,
  args: TArgs,
  context: TContext,
  info: GraphQLResolveInfo
) => AsyncIterable<TResult> | Promise<AsyncIterable<TResult>>;

export type SubscriptionResolveFn<TResult, TParent, TContext, TArgs> = (
  parent: TParent,
  args: TArgs,
  context: TContext,
  info: GraphQLResolveInfo
) => TResult | Promise<TResult>;

export interface SubscriptionSubscriberObject<TResult, TKey extends string, TParent, TContext, TArgs> {
  subscribe: SubscriptionSubscribeFn<{ [key in TKey]: TResult }, TParent, TContext, TArgs>;
  resolve?: SubscriptionResolveFn<TResult, { [key in TKey]: TResult }, TContext, TArgs>;
}

export interface SubscriptionResolverObject<TResult, TParent, TContext, TArgs> {
  subscribe: SubscriptionSubscribeFn<any, TParent, TContext, TArgs>;
  resolve: SubscriptionResolveFn<TResult, any, TContext, TArgs>;
}

export type SubscriptionObject<TResult, TKey extends string, TParent, TContext, TArgs> =
  | SubscriptionSubscriberObject<TResult, TKey, TParent, TContext, TArgs>
  | SubscriptionResolverObject<TResult, TParent, TContext, TArgs>;

export type SubscriptionResolver<TResult, TKey extends string, TParent = {}, TContext = {}, TArgs = {}> =
  | ((...args: any[]) => SubscriptionObject<TResult, TKey, TParent, TContext, TArgs>)
  | SubscriptionObject<TResult, TKey, TParent, TContext, TArgs>;

export type TypeResolveFn<TTypes, TParent = {}, TContext = {}> = (
  parent: TParent,
  context: TContext,
  info: GraphQLResolveInfo
) => Maybe<TTypes> | Promise<Maybe<TTypes>>;

export type IsTypeOfResolverFn<T = {}, TContext = {}> = (obj: T, context: TContext, info: GraphQLResolveInfo) => boolean | Promise<boolean>;

export type NextResolverFn<T> = () => Promise<T>;

export type DirectiveResolverFn<TResult = {}, TParent = {}, TContext = {}, TArgs = {}> = (
  next: NextResolverFn<TResult>,
  parent: TParent,
  args: TArgs,
  context: TContext,
  info: GraphQLResolveInfo
) => TResult | Promise<TResult>;



/** Mapping between all available schema types and the resolvers types */
export type ResolversTypes = {
  Boolean: ResolverTypeWrapper<Scalars['Boolean']['output']>;
  Customer: ResolverTypeWrapper<CustomerModel>;
  CustomerAccessToken: ResolverTypeWrapper<CustomerAccessToken>;
  CustomerAccessTokenCreatePayload: ResolverTypeWrapper<CustomerAccessTokenCreatePayload>;
  CustomerCreateInput: CustomerCreateInput;
  CustomerCreatePayload: ResolverTypeWrapper<Omit<CustomerCreatePayload, 'customer'> & { customer: ResolversTypes['Customer'] }>;
  CustomerDeleteInput: CustomerDeleteInput;
  CustomerDeletePayload: ResolverTypeWrapper<CustomerDeletePayload>;
  CustomerUpdateInput: CustomerUpdateInput;
  CustomerUpdatePayload: ResolverTypeWrapper<Omit<CustomerUpdatePayload, 'customer'> & { customer: ResolversTypes['Customer'] }>;
  Date: ResolverTypeWrapper<Scalars['Date']['output']>;
  FeedbackStat: ResolverTypeWrapper<FeedbackStat>;
  FeedbackStatInput: FeedbackStatInput;
  FeedbackStatValue: ResolverTypeWrapper<FeedbackStatValue>;
  ID: ResolverTypeWrapper<Scalars['ID']['output']>;
  Int: ResolverTypeWrapper<Scalars['Int']['output']>;
  LanguageCode: LanguageCode;
  Mutation: ResolverTypeWrapper<{}>;
  Query: ResolverTypeWrapper<{}>;
  Reschedule: ResolverTypeWrapper<Reschedule>;
  RescheduleInput: RescheduleInput;
  ReschedulePayload: ResolverTypeWrapper<ReschedulePayload>;
  Schedule: ResolverTypeWrapper<Schedule>;
  ScheduleDayWithTime: ResolverTypeWrapper<ScheduleDayWithTime>;
  ScheduleDayWithTimeInput: ScheduleDayWithTimeInput;
  ScheduleRecommendation: ResolverTypeWrapper<ScheduleRecommendation>;
  ScheduleUpsertInput: ScheduleUpsertInput;
  ScheduleUpsertPayload: ResolverTypeWrapper<ScheduleUpsertPayload>;
  SessionCountStat: ResolverTypeWrapper<SessionCountStat>;
  SessionStreakStat: ResolverTypeWrapper<SessionStreakStat>;
  SessionWeeklyStat: ResolverTypeWrapper<SessionWeeklyStat>;
  SessionWeeklyStatInput: SessionWeeklyStatInput;
  Stats: ResolverTypeWrapper<StatsModel>;
  String: ResolverTypeWrapper<Scalars['String']['output']>;
  Treatment: ResolverTypeWrapper<TreatmentModel>;
  TreatmentDateRangeInput: TreatmentDateRangeInput;
  TreatmentFeedback: ResolverTypeWrapper<TreatmentFeedbackModel>;
  TreatmentFeedbackInput: TreatmentFeedbackInput;
  TreatmentFeedbackQuestion: ResolverTypeWrapper<TreatmentFeedbackQuestion>;
  TreatmentFeedbackQuestionExpectedType: TreatmentFeedbackQuestionExpectedType;
  TreatmentFeedbackResponse: ResolverTypeWrapper<Scalars['TreatmentFeedbackResponse']['output']>;
  TreatmentSession: ResolverTypeWrapper<TreatmentSessionModel>;
  TreatmentSessionInput: TreatmentSessionInput;
  TreatmentState: TreatmentState;
  TreatmentUpsertInput: TreatmentUpsertInput;
  TreatmentUpsertPayload: ResolverTypeWrapper<Omit<TreatmentUpsertPayload, 'treatment'> & { treatment: ResolversTypes['Treatment'] }>;
};

/** Mapping between all available schema types and the resolvers parents */
export type ResolversParentTypes = {
  Boolean: Scalars['Boolean']['output'];
  Customer: CustomerModel;
  CustomerAccessToken: CustomerAccessToken;
  CustomerAccessTokenCreatePayload: CustomerAccessTokenCreatePayload;
  CustomerCreateInput: CustomerCreateInput;
  CustomerCreatePayload: Omit<CustomerCreatePayload, 'customer'> & { customer: ResolversParentTypes['Customer'] };
  CustomerDeleteInput: CustomerDeleteInput;
  CustomerDeletePayload: CustomerDeletePayload;
  CustomerUpdateInput: CustomerUpdateInput;
  CustomerUpdatePayload: Omit<CustomerUpdatePayload, 'customer'> & { customer: ResolversParentTypes['Customer'] };
  Date: Scalars['Date']['output'];
  FeedbackStat: FeedbackStat;
  FeedbackStatInput: FeedbackStatInput;
  FeedbackStatValue: FeedbackStatValue;
  ID: Scalars['ID']['output'];
  Int: Scalars['Int']['output'];
  Mutation: {};
  Query: {};
  Reschedule: Reschedule;
  RescheduleInput: RescheduleInput;
  ReschedulePayload: ReschedulePayload;
  Schedule: Schedule;
  ScheduleDayWithTime: ScheduleDayWithTime;
  ScheduleDayWithTimeInput: ScheduleDayWithTimeInput;
  ScheduleRecommendation: ScheduleRecommendation;
  ScheduleUpsertInput: ScheduleUpsertInput;
  ScheduleUpsertPayload: ScheduleUpsertPayload;
  SessionCountStat: SessionCountStat;
  SessionStreakStat: SessionStreakStat;
  SessionWeeklyStat: SessionWeeklyStat;
  SessionWeeklyStatInput: SessionWeeklyStatInput;
  Stats: StatsModel;
  String: Scalars['String']['output'];
  Treatment: TreatmentModel;
  TreatmentDateRangeInput: TreatmentDateRangeInput;
  TreatmentFeedback: TreatmentFeedbackModel;
  TreatmentFeedbackInput: TreatmentFeedbackInput;
  TreatmentFeedbackQuestion: TreatmentFeedbackQuestion;
  TreatmentFeedbackResponse: Scalars['TreatmentFeedbackResponse']['output'];
  TreatmentSession: TreatmentSessionModel;
  TreatmentSessionInput: TreatmentSessionInput;
  TreatmentUpsertInput: TreatmentUpsertInput;
  TreatmentUpsertPayload: Omit<TreatmentUpsertPayload, 'treatment'> & { treatment: ResolversParentTypes['Treatment'] };
};

export type CustomerResolvers<ContextType = Context, ParentType extends ResolversParentTypes['Customer'] = ResolversParentTypes['Customer']> = {
  authProviderId?: Resolver<ResolversTypes['ID'], ParentType, ContextType>;
  deviceSerialNumber?: Resolver<Maybe<ResolversTypes['String']>, ParentType, ContextType>;
  email?: Resolver<ResolversTypes['String'], ParentType, ContextType>;
  fullName?: Resolver<ResolversTypes['String'], ParentType, ContextType>;
  id?: Resolver<ResolversTypes['ID'], ParentType, ContextType>;
  languageCode?: Resolver<ResolversTypes['LanguageCode'], ParentType, ContextType>;
  latestDoneTreatment?: Resolver<Maybe<ResolversTypes['Treatment']>, ParentType, ContextType>;
  reasonOfPurchase?: Resolver<Array<ResolversTypes['String']>, ParentType, ContextType>;
  schedule?: Resolver<Maybe<ResolversTypes['Schedule']>, ParentType, ContextType>;
  stats?: Resolver<ResolversTypes['Stats'], ParentType, ContextType>;
  timeZone?: Resolver<ResolversTypes['String'], ParentType, ContextType>;
  treatments?: Resolver<Array<ResolversTypes['Treatment']>, ParentType, ContextType, RequireFields<CustomerTreatmentsArgs, 'input'>>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type CustomerAccessTokenResolvers<ContextType = Context, ParentType extends ResolversParentTypes['CustomerAccessToken'] = ResolversParentTypes['CustomerAccessToken']> = {
  accessToken?: Resolver<ResolversTypes['String'], ParentType, ContextType>;
  expiresAt?: Resolver<ResolversTypes['Date'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type CustomerAccessTokenCreatePayloadResolvers<ContextType = Context, ParentType extends ResolversParentTypes['CustomerAccessTokenCreatePayload'] = ResolversParentTypes['CustomerAccessTokenCreatePayload']> = {
  customerAccessToken?: Resolver<ResolversTypes['CustomerAccessToken'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type CustomerCreatePayloadResolvers<ContextType = Context, ParentType extends ResolversParentTypes['CustomerCreatePayload'] = ResolversParentTypes['CustomerCreatePayload']> = {
  customer?: Resolver<ResolversTypes['Customer'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type CustomerDeletePayloadResolvers<ContextType = Context, ParentType extends ResolversParentTypes['CustomerDeletePayload'] = ResolversParentTypes['CustomerDeletePayload']> = {
  id?: Resolver<ResolversTypes['ID'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type CustomerUpdatePayloadResolvers<ContextType = Context, ParentType extends ResolversParentTypes['CustomerUpdatePayload'] = ResolversParentTypes['CustomerUpdatePayload']> = {
  customer?: Resolver<ResolversTypes['Customer'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export interface DateScalarConfig extends GraphQLScalarTypeConfig<ResolversTypes['Date'], any> {
  name: 'Date';
}

export type FeedbackStatResolvers<ContextType = Context, ParentType extends ResolversParentTypes['FeedbackStat'] = ResolversParentTypes['FeedbackStat']> = {
  color?: Resolver<ResolversTypes['String'], ParentType, ContextType>;
  feedback?: Resolver<Array<ResolversTypes['FeedbackStatValue']>, ParentType, ContextType>;
  tag?: Resolver<ResolversTypes['String'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type FeedbackStatValueResolvers<ContextType = Context, ParentType extends ResolversParentTypes['FeedbackStatValue'] = ResolversParentTypes['FeedbackStatValue']> = {
  date?: Resolver<ResolversTypes['Date'], ParentType, ContextType>;
  response?: Resolver<ResolversTypes['TreatmentFeedbackResponse'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type MutationResolvers<ContextType = Context, ParentType extends ResolversParentTypes['Mutation'] = ResolversParentTypes['Mutation']> = {
  customerCreate?: Resolver<ResolversTypes['CustomerCreatePayload'], ParentType, ContextType, RequireFields<MutationCustomerCreateArgs, 'input'>>;
  customerDelete?: Resolver<ResolversTypes['CustomerDeletePayload'], ParentType, ContextType, RequireFields<MutationCustomerDeleteArgs, 'input'>>;
  customerUpdate?: Resolver<ResolversTypes['CustomerUpdatePayload'], ParentType, ContextType, RequireFields<MutationCustomerUpdateArgs, 'input'>>;
  reschedule?: Resolver<ResolversTypes['ReschedulePayload'], ParentType, ContextType, RequireFields<MutationRescheduleArgs, 'input'>>;
  scheduleUpsert?: Resolver<ResolversTypes['ScheduleUpsertPayload'], ParentType, ContextType, RequireFields<MutationScheduleUpsertArgs, 'input'>>;
  treatmentUpsert?: Resolver<ResolversTypes['TreatmentUpsertPayload'], ParentType, ContextType, RequireFields<MutationTreatmentUpsertArgs, 'input'>>;
};

export type QueryResolvers<ContextType = Context, ParentType extends ResolversParentTypes['Query'] = ResolversParentTypes['Query']> = {
  customer?: Resolver<ResolversTypes['Customer'], ParentType, ContextType>;
  scheduleRecommendations?: Resolver<Array<ResolversTypes['ScheduleRecommendation']>, ParentType, ContextType>;
  treatmentFeedbackQuestions?: Resolver<Array<ResolversTypes['TreatmentFeedbackQuestion']>, ParentType, ContextType>;
};

export type RescheduleResolvers<ContextType = Context, ParentType extends ResolversParentTypes['Reschedule'] = ResolversParentTypes['Reschedule']> = {
  currentDate?: Resolver<ResolversTypes['Date'], ParentType, ContextType>;
  id?: Resolver<ResolversTypes['ID'], ParentType, ContextType>;
  oldDate?: Resolver<ResolversTypes['Date'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type ReschedulePayloadResolvers<ContextType = Context, ParentType extends ResolversParentTypes['ReschedulePayload'] = ResolversParentTypes['ReschedulePayload']> = {
  reschedule?: Resolver<ResolversTypes['Reschedule'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type ScheduleResolvers<ContextType = Context, ParentType extends ResolversParentTypes['Schedule'] = ResolversParentTypes['Schedule']> = {
  daysWithTime?: Resolver<Array<ResolversTypes['ScheduleDayWithTime']>, ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type ScheduleDayWithTimeResolvers<ContextType = Context, ParentType extends ResolversParentTypes['ScheduleDayWithTime'] = ResolversParentTypes['ScheduleDayWithTime']> = {
  dayOfWeek?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  hour?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  minute?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type ScheduleRecommendationResolvers<ContextType = Context, ParentType extends ResolversParentTypes['ScheduleRecommendation'] = ResolversParentTypes['ScheduleRecommendation']> = {
  daysWithTime?: Resolver<Array<ResolversTypes['ScheduleDayWithTime']>, ParentType, ContextType>;
  id?: Resolver<ResolversTypes['ID'], ParentType, ContextType>;
  title?: Resolver<ResolversTypes['String'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type ScheduleUpsertPayloadResolvers<ContextType = Context, ParentType extends ResolversParentTypes['ScheduleUpsertPayload'] = ResolversParentTypes['ScheduleUpsertPayload']> = {
  schedule?: Resolver<ResolversTypes['Schedule'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type SessionCountStatResolvers<ContextType = Context, ParentType extends ResolversParentTypes['SessionCountStat'] = ResolversParentTypes['SessionCountStat']> = {
  last12Months?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  last30Days?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  totalSessions?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type SessionStreakStatResolvers<ContextType = Context, ParentType extends ResolversParentTypes['SessionStreakStat'] = ResolversParentTypes['SessionStreakStat']> = {
  weeks?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type SessionWeeklyStatResolvers<ContextType = Context, ParentType extends ResolversParentTypes['SessionWeeklyStat'] = ResolversParentTypes['SessionWeeklyStat']> = {
  totalSessions?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  week?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  year?: Resolver<ResolversTypes['Int'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type StatsResolvers<ContextType = Context, ParentType extends ResolversParentTypes['Stats'] = ResolversParentTypes['Stats']> = {
  feedback?: Resolver<Array<ResolversTypes['FeedbackStat']>, ParentType, ContextType, RequireFields<StatsFeedbackArgs, 'input'>>;
  sessionCount?: Resolver<ResolversTypes['SessionCountStat'], ParentType, ContextType>;
  sessionStreak?: Resolver<ResolversTypes['SessionStreakStat'], ParentType, ContextType>;
  sessionsPerWeek?: Resolver<Array<ResolversTypes['SessionWeeklyStat']>, ParentType, ContextType, RequireFields<StatsSessionsPerWeekArgs, 'input'>>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type TreatmentResolvers<ContextType = Context, ParentType extends ResolversParentTypes['Treatment'] = ResolversParentTypes['Treatment']> = {
  date?: Resolver<ResolversTypes['Date'], ParentType, ContextType>;
  feedback?: Resolver<Array<ResolversTypes['TreatmentFeedback']>, ParentType, ContextType>;
  session?: Resolver<Maybe<ResolversTypes['TreatmentSession']>, ParentType, ContextType>;
  state?: Resolver<ResolversTypes['TreatmentState'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type TreatmentFeedbackResolvers<ContextType = Context, ParentType extends ResolversParentTypes['TreatmentFeedback'] = ResolversParentTypes['TreatmentFeedback']> = {
  id?: Resolver<ResolversTypes['ID'], ParentType, ContextType>;
  question?: Resolver<ResolversTypes['TreatmentFeedbackQuestion'], ParentType, ContextType>;
  response?: Resolver<ResolversTypes['TreatmentFeedbackResponse'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type TreatmentFeedbackQuestionResolvers<ContextType = Context, ParentType extends ResolversParentTypes['TreatmentFeedbackQuestion'] = ResolversParentTypes['TreatmentFeedbackQuestion']> = {
  expectedType?: Resolver<ResolversTypes['TreatmentFeedbackQuestionExpectedType'], ParentType, ContextType>;
  id?: Resolver<ResolversTypes['ID'], ParentType, ContextType>;
  text?: Resolver<ResolversTypes['String'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export interface TreatmentFeedbackResponseScalarConfig extends GraphQLScalarTypeConfig<ResolversTypes['TreatmentFeedbackResponse'], any> {
  name: 'TreatmentFeedbackResponse';
}

export type TreatmentSessionResolvers<ContextType = Context, ParentType extends ResolversParentTypes['TreatmentSession'] = ResolversParentTypes['TreatmentSession']> = {
  finishedAt?: Resolver<Maybe<ResolversTypes['Date']>, ParentType, ContextType>;
  id?: Resolver<ResolversTypes['ID'], ParentType, ContextType>;
  startedAt?: Resolver<ResolversTypes['Date'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type TreatmentUpsertPayloadResolvers<ContextType = Context, ParentType extends ResolversParentTypes['TreatmentUpsertPayload'] = ResolversParentTypes['TreatmentUpsertPayload']> = {
  treatment?: Resolver<ResolversTypes['Treatment'], ParentType, ContextType>;
  __isTypeOf?: IsTypeOfResolverFn<ParentType, ContextType>;
};

export type Resolvers<ContextType = Context> = {
  Customer?: CustomerResolvers<ContextType>;
  CustomerAccessToken?: CustomerAccessTokenResolvers<ContextType>;
  CustomerAccessTokenCreatePayload?: CustomerAccessTokenCreatePayloadResolvers<ContextType>;
  CustomerCreatePayload?: CustomerCreatePayloadResolvers<ContextType>;
  CustomerDeletePayload?: CustomerDeletePayloadResolvers<ContextType>;
  CustomerUpdatePayload?: CustomerUpdatePayloadResolvers<ContextType>;
  Date?: GraphQLScalarType;
  FeedbackStat?: FeedbackStatResolvers<ContextType>;
  FeedbackStatValue?: FeedbackStatValueResolvers<ContextType>;
  Mutation?: MutationResolvers<ContextType>;
  Query?: QueryResolvers<ContextType>;
  Reschedule?: RescheduleResolvers<ContextType>;
  ReschedulePayload?: ReschedulePayloadResolvers<ContextType>;
  Schedule?: ScheduleResolvers<ContextType>;
  ScheduleDayWithTime?: ScheduleDayWithTimeResolvers<ContextType>;
  ScheduleRecommendation?: ScheduleRecommendationResolvers<ContextType>;
  ScheduleUpsertPayload?: ScheduleUpsertPayloadResolvers<ContextType>;
  SessionCountStat?: SessionCountStatResolvers<ContextType>;
  SessionStreakStat?: SessionStreakStatResolvers<ContextType>;
  SessionWeeklyStat?: SessionWeeklyStatResolvers<ContextType>;
  Stats?: StatsResolvers<ContextType>;
  Treatment?: TreatmentResolvers<ContextType>;
  TreatmentFeedback?: TreatmentFeedbackResolvers<ContextType>;
  TreatmentFeedbackQuestion?: TreatmentFeedbackQuestionResolvers<ContextType>;
  TreatmentFeedbackResponse?: GraphQLScalarType;
  TreatmentSession?: TreatmentSessionResolvers<ContextType>;
  TreatmentUpsertPayload?: TreatmentUpsertPayloadResolvers<ContextType>;
};

