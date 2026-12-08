import customerResolver from './customer/index.js';
import scalarsResolver from './scalars.js';
import scheduleResolver from './schedule/index.js';
import statsResolver from './stats/index.js';
import treatmentResolver from './treatment/index.js';

const resolvers = [
  customerResolver,
  scalarsResolver,
  scheduleResolver,
  statsResolver,
  treatmentResolver,
];

export default resolvers;
