import { Component, EventEmitter, Input, Output } from '@angular/core';
import { NzInputModule } from 'ng-zorro-antd/input';

@Component({
    selector: 'app-color-picker',
    templateUrl: './color-picker.component.html',
    styleUrls: ['./color-picker.component.scss'],
    standalone: true,
    imports: [NzInputModule],
})
export class ColorPickerComponent {
  @Input('default') default: any;
  @Input('label') label: string = '';

  @Output('interfaceColorChange') interfaceColorChange =
    new EventEmitter<any>();

  detectChange(event: any) {
    const color = event.target.value;
    this.interfaceColorChange.emit({
      color,
    });
  }
}
