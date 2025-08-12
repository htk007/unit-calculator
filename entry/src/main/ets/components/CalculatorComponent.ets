import { converters, AnyUnit } from '../utils/UnitUtils';
import { LengthUnit, LENGTH_UNITS } from '../utils/UnitEnums';
import { CalcResultComponent } from './CalcResultComponent';
import { CalcButton } from './CalcButton';

@Component
export struct CalculatorComponent {
  @State private fromNumber: string = '0';
  @State private toNumber: string = '0';
  @State private fromUnit: AnyUnit = LengthUnit.CENTIMETER;
  @State private toUnit: AnyUnit = LengthUnit.METER;
  @State unitCategory: string = converters[0].category;
  @State private errorMessage: string = '';

  private unitCategories: string[] = converters.map((e) => e.category)
  private context: UIContext = this.getUIContext();
  private buttonLayout: string[][] = [
    ['7', '8', '9', 'C'],
    ['4', '5', '6', '.'],
    ['1', '2', '3', '0']
  ];

  convertUnit(value: number): number {
    const converter = converters.find(entry =>
    entry.units.includes(this.fromUnit) && entry.units.includes(this.toUnit)
    );

    if (!converter) {
      throw new Error(this.context.resourceManager.getStringSync($r('app.string.error_incompatible_units')));
    }
    return converter.fn(value, this.fromUnit, this.toUnit);
  }

  currentConverter() {
    return converters.find(entry =>
    entry.units.includes(this.fromUnit) && entry.units.includes(this.toUnit)
    );
  }

  selectedUnitIndex(unit: AnyUnit): number {
    const converter = this.currentConverter();
    const selectedIndex = (converter?.units ?? LENGTH_UNITS).indexOf(unit);
    return selectedIndex < 0 ? 0 : selectedIndex;
  }

  handleInput(input: string) {
    this.errorMessage = ''; // Clear previous errors
    try {
      switch (input) {
        case 'C':
          this.clear();
          break;
        case '.':
          this.appendDecimal();
          break;
        default:
          this.appendNumber(input);
          break;
      }
      this.updateConversion();
    } catch (error) {
      this.errorMessage = error.message;
    }
  }

  private appendNumber(num: string) {
    if (this.fromNumber.length >= 12) return; // Limit input length
    if (this.fromNumber === '0') {
      this.fromNumber = num;
    } else {
      this.fromNumber += num;
    }
  }

  private appendDecimal() {
    if (!this.fromNumber.includes('.')) {
      this.fromNumber += '.';
    }
  }

  private clear() {
    this.fromNumber = '0';
    this.toNumber = '0';
  }

  private updateConversion() {
    const value = parseFloat(this.fromNumber);
    if (!isNaN(value)) {
      this.toNumber = this.convertUnit(value).toString();
    }
  }

  build() {
    Column() {
      // ... (rest of the build method is the same)
      CalcResultComponent({
        fromNumber: this.fromNumber,
        toNumber: this.toNumber,
        fromUnit: this.fromUnit,
        toUnit: this.toUnit,
        unitCategory: this.unitCategory,
        onUnitCatClicked: () => {
          this.context.showTextPickerDialog({
            range: this.unitCategories,
            selected: this.unitCategories.indexOf(this.unitCategory),
            onAccept: (value: TextPickerResult) => {
              const newCat = this.unitCategories[value.index];
              if (newCat && newCat !== this.unitCategory) {
                this.unitCategory = newCat;
                const converter = converters.find((e) => e.category === newCat);
                if (converter) {
                  this.fromUnit = converter.units[0];
                  this.toUnit = converter.units[1];
                  this.updateConversion();
                }
              }
            },
          })
        },
        onFromUnitClicked: () => {
          this.context.showTextPickerDialog({
            range: this.currentConverter()?.units ?? LENGTH_UNITS,
            selected: this.selectedUnitIndex(this.fromUnit),
            onAccept: (value: TextPickerResult) => {
              const newUnit = this.currentConverter()?.units.find((unit) => unit === value.value);
              if (newUnit) {
                if (newUnit === this.toUnit) this.toUnit = this.fromUnit;
                this.fromUnit = newUnit;
                this.updateConversion();
              }
            },
          })
        },
        onToUnitClicked: () => {
          this.context.showTextPickerDialog({
            range: this.currentConverter()?.units ?? LENGTH_UNITS,
            selected: this.selectedUnitIndex(this.toUnit),
            onAccept: (value: TextPickerResult) => {
              const newUnit = this.currentConverter()?.units.find((unit) => unit === value.value);
              if (newUnit) {
                if (newUnit === this.fromUnit) this.fromUnit = this.toUnit;
                this.toUnit = newUnit;
                this.updateConversion();
              }
            },
          })
        }
      })

      if (this.errorMessage) {
        Text(this.errorMessage)
          .fontColor(Color.Red)
          .fontSize('12vp')
          .margin({ top: '4vp' })
      }

      Divider()
        .margin({ top: '2vp' })
        .vertical(false)
        .color('#ffececec')

      Column({ space: '4vp' }) {
        ForEach(this.buttonLayout, (row: string[]) => {
          Row({ space: '4vp' }) {
            ForEach(row, (buttonText: string) => {
              CalcButton({
                text: buttonText,
                color: buttonText === 'C' ? '#ffd6ca82' : undefined,
                onBtnClick: () => this.handleInput(buttonText)
              }).layoutWeight(1)
            })
          }
          .justifyContent(FlexAlign.Center)
          .width('100%')
        })
      }
      .margin({ top: '2vp' })
      .padding({ left: '32vp', right: '32vp' })
    }
    .width('100%')
    .padding({ bottom: '16vp' })
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}
