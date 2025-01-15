import { Component, EventEmitter, Input, Output } from '@angular/core';
import { NgIf } from '@angular/common';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';

@Component({
    selector: 'app-simple-back-navigation',
    templateUrl: './simple-back-navigation.component.html',
    styleUrls: ['./simple-back-navigation.component.scss'],
    standalone: true,
    imports: [
        NzIconModule,
        NzButtonModule,
        NgIf,
    ],
})
export class SimpleBackNavigationComponent {
  @Input('haveIconText') haveIconText: boolean = false;
  @Input('haveRemoveButton') haveRemoveButton: boolean = false;
  @Input('haveTitle') haveTitle: boolean = false;
  @Input('titleText') titleText: string = 'Ajouter';
  @Input('IconText') IconText: string = '';

  @Output('removeButtonPressed') removeButtonPressed: EventEmitter<boolean> =
    new EventEmitter();

  goBack() {
    window.history.back();
  }

  onRemoveAction() {
    this.removeButtonPressed.emit(true);
  }
}
