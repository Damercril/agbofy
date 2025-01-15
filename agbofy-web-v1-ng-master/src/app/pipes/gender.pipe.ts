import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'gender',
  standalone: true,
})
export class GenderPipe implements PipeTransform {
  mappingDatas = [
    {
      value: 'MALE',
      label: 'Masculin',
    },
    {
      value: 'FEMALE',
      label: 'Feminin',
    },
  ];

  transform(value: string): string {
    const element = this.mappingDatas.find((item) => item.value === value);

    return element?.label || value;
  }
}
