// A dose becomes "missed" when nobody pressed Taken within 30 minutes of its time.
export const isMissed = (dose, now) => !dose.takenPressedAt && now - dose.time > 30 * 60 * 1000;
