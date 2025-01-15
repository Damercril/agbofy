import { Component, EventEmitter, Output } from '@angular/core';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
    selector: 'app-add-button',
    templateUrl: './add-button.component.html',
    styleUrls: ['./add-button.component.scss'],
    standalone: true,
    imports: [NzButtonModule, NzIconModule],
})
export class AddButtonComponent {
  @Output('onCreate') onCreate: EventEmitter<any> = new EventEmitter();

  goCreate() {
    this.onCreate.emit();
  }
}
