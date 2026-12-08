import type { CodegenConfig } from '@graphql-codegen/cli';

const config: CodegenConfig = {
  overwrite: true,
  schema: './src/graphql/types/**.graphql',
  generates: {
    'src/graphql/generated/graphql.ts': {
      plugins: ['typescript', 'typescript-resolvers'],
      config: {
        contextType: '../context#Context',
        mappers: {
          Customer: '../../models#CustomerModel',
          Stats: '../../models#StatsModel',
          Treatment: '../../models#TreatmentModel',
          TreatmentFeedback: '../../models#TreatmentFeedbackModel',
          TreatmentSession: '../../models#TreatmentSessionModel',
        },
        scalars: {
          Date: 'Date',
          TreatmentFeedbackResponse: '../../models#TreatmentFeedbackResponseModel'
        },
      },
    },
    'src/graphql/generated/schema.graphql': {
      plugins: ['schema-ast'],
      config: {
        includeDirectives: true,
      },
    },
  },
};

export default config;
