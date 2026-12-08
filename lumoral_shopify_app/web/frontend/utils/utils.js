import { format } from 'date-fns';

const formatReadableDate = (isoString) => {
  const date = new Date(isoString);
  const now = new Date();
  const isPast = date < now;
  return [format(date, "MMM d, yy 'at' HH:mm"), isPast];
};

export { formatReadableDate };
