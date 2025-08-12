import {
  AngleUnit,
  EnergyUnit,
  PowerUnit,
  PressureUnit,
  SpeedUnit,
  TimeUnit,
  LengthUnit,
  WeightUnit,
  TemperatureUnit,
  VolumeUnit,
  AreaUnit,
  LENGTH_UNITS,
  WEIGHT_UNITS,
  TEMPERATURE_UNITS,
  VOLUME_UNITS,
  AREA_UNITS,
  SPEED_UNITS,
  TIME_UNITS,
  PRESSURE_UNITS,
  ENERGY_UNITS,
  POWER_UNITS,
  ANGLE_UNITS,
} from './UnitEnums';
import { CONVERSION_FACTORS, DECIMAL_COUNT } from '../constants/UnitConstants';

export type AnyUnit =
  | LengthUnit
  | WeightUnit
  | TemperatureUnit
  | VolumeUnit
  | AreaUnit
  | SpeedUnit
  | TimeUnit
  | PressureUnit
  | EnergyUnit
  | PowerUnit
  | AngleUnit;

interface UnitConverter<T extends AnyUnit> {
  category: string;
  units: readonly T[];
  fn: (value: number, from: T, to: T) => number;
}

// Helper function to create a generic conversion function
function createConverterFn<T extends AnyUnit>(
  factors: Record<T, number>,
  decimals: Record<T, number>
): (value: number, from: T, to: T) => number {
  return (value, from, to) => {
    const fromFactor = factors[from];
    const toFactor = factors[to];
    if (fromFactor === undefined || toFactor === undefined) {
      throw new Error(`Conversion factors not found for units: ${from}, ${to}`);
    }
    const baseValue = value * fromFactor;
    const convertedValue = baseValue / toFactor;
    return UnitConversion.roundTo(convertedValue, decimals[to] ?? 2);
  };
}

export const converters: UnitConverter<any>[] = [
  {
    category: 'Length',
    units: LENGTH_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Length, DECIMAL_COUNT.Length),
  },
  {
    category: 'Weight',
    units: WEIGHT_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Weight, DECIMAL_COUNT.Weight),
  },
  {
    category: 'Temperature',
    units: TEMPERATURE_UNITS,
    fn: (value, from, to) => UnitConversion.convertTemperature(value, from as TemperatureUnit, to as TemperatureUnit),
  },
  {
    category: 'Volume',
    units: VOLUME_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Volume, DECIMAL_COUNT.Volume),
  },
  {
    category: 'Area',
    units: AREA_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Area, DECIMAL_COUNT.Area),
  },
  {
    category: 'Speed',
    units: SPEED_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Speed, DECIMAL_COUNT.Speed),
  },
  {
    category: 'Time',
    units: TIME_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Time, DECIMAL_COUNT.Time),
  },
  {
    category: 'Pressure',
    units: PRESSURE_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Pressure, DECIMAL_COUNT.Pressure),
  },
  {
    category: 'Energy',
    units: ENERGY_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Energy, DECIMAL_COUNT.Energy),
  },
  {
    category: 'Power',
    units: POWER_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Power, DECIMAL_COUNT.Power),
  },
  {
    category: 'Angle',
    units: ANGLE_UNITS,
    fn: createConverterFn(CONVERSION_FACTORS.Angle, DECIMAL_COUNT.Angle),
  },
];

class UnitConversion {
  // Round to with decimals digit count
  static roundTo(value: number, decimals: number): number {
    const factor = Math.pow(10, decimals);
    return Math.round(value * factor) / factor;
  }

  // TEMPERATURE
  static convertTemperature(value: number, from: TemperatureUnit, to: TemperatureUnit): number {
    if (from === to) {
      return value;
    }

    const decimalCount = DECIMAL_COUNT.Temperature;

    let celsius = value;

    if (from === TemperatureUnit.FAHRENHEIT) {
      celsius = ((value - 32) * 5) / 9;
    } else if (from === TemperatureUnit.KELVIN) {
      celsius = value - 273.15;
    }

    let result: number;

    if (to === TemperatureUnit.FAHRENHEIT) {
      result = (celsius * 9) / 5 + 32;
    } else if (to === TemperatureUnit.KELVIN) {
      result = celsius + 273.15;
    } else {
      result = celsius;
    }

    return UnitConversion.roundTo(result, decimalCount[to]);
  }
}
