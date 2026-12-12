const double weightKgFactor = 10;
const double heightCmFactor = 6.25;
const double ageYearFactor = 5;
const double maleBmrOffset = 5;
const double femaleBmrOffset = 161;

const double rareActivityFactor = 1.2;
const double lightActivityFactor = 1.375;
const double moderateActivityFactor = 1.55;
const double heavyActivityFactor = 1.725;

const int weightLossDeficit = 500;

// Brief hanya menetapkan defisit turun berat.
// Surplus naik berat memakai angka yang sama supaya tujuan itu punya target.
const int weightGainSurplus = 500;

const int minCaloriesFemale = 1200;
const int minCaloriesMale = 1500;
