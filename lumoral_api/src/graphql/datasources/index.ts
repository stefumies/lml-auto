import CustomerDataSource from './CustomerDataSource.js';
import TreatmentDataSource from './TreatmentDataSource.js';
import StatsDataSource from './StatsDataSource.js';
import ScheduleDataSource from './ScheduleDataSource.js';
import FirebaseDataSource from './FirebaseDataSource.js';

export type DataSources = {
  customer: CustomerDataSource;
  firebase: FirebaseDataSource;
  treatment: TreatmentDataSource;
  stats: StatsDataSource;
  schedule: ScheduleDataSource;
};

export function initializeDataSources(): DataSources {
  return {
    customer: new CustomerDataSource(),
    treatment: new TreatmentDataSource(),
    schedule: new ScheduleDataSource(),
    stats: new StatsDataSource(),
    firebase: new FirebaseDataSource(),
  };
}
