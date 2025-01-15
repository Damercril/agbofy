import { Component, EventEmitter, Input, Output } from '@angular/core';
import { NgClass } from '@angular/common';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-simple-top-navigation',
  templateUrl: './simple-top-navigation.component.html',
  styleUrls: ['./simple-top-navigation.component.scss'],
  standalone: true,
  imports: [NzButtonModule, NzWaveModule, NzIconModule, NgClass, FormsModule],
})
export class SimpleTopNavigationComponent {
  @Input('activeMode') activeMode: string = 'LIST';
  @Input('icon') icon: string = 'plus';
  @Output('toggleView') toggleView: EventEmitter<string> = new EventEmitter();
  @Output('onNavigateCreate') onNavigateCreate: EventEmitter<any> =
    new EventEmitter();

  search: string = '';
  @Output('onSearch') onSearch: EventEmitter<any> = new EventEmitter();

  onToggleViewMode(mode: string) {
    this.toggleView.emit(mode);
  }

  changeSearch(event: any) {
    this.search = event;
    this.onSearch.emit(this.search);
  }

  onAction() {
    this.onNavigateCreate.emit(true);
  }
}
