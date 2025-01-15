import { Component, EventEmitter, Input, Output } from '@angular/core';
import { ColorPickerModule } from 'ngx-color-picker';

@Component({
    selector: 'app-simple-color-picker',
    templateUrl: './simple-color-picker.component.html',
    styleUrls: ['./simple-color-picker.component.scss'],
    standalone: true,
    imports: [ColorPickerModule],
})
export class SimpleColorPickerComponent {
  @Input('label') label: string = 'Couleur';
  @Input('selectedColor') selectedColor: string = '#ffffff';
  @Input('key') key: string = '';

  @Output('onColorChange') onColorChange: EventEmitter<any> =
    new EventEmitter<any>();

  saveColor(event: any) {
    this.onColorChange.emit({
      color: event,
      key: this.key,
    });
    // You can save the color to a variable or perform any other action here
  }
}
