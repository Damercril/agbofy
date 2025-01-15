import { Component, EventEmitter, Input, Output } from '@angular/core';
import { NgClass } from '@angular/common';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-topnavigation-ui',
  templateUrl: './topnavigation-ui.component.html',
  styleUrls: ['./topnavigation-ui.component.scss'],
  standalone: true,
  imports: [NzButtonModule, NzWaveModule, NzIconModule, NgClass, FormsModule],
})
export class TopnavigationUIComponent {
  @Input('activeMode') activeMode: string = 'LIST';
  @Output('toggleView') toggleView: EventEmitter<string> = new EventEmitter();
  @Output('onNavigateCreate') onNavigateCreate: EventEmitter<any> =
    new EventEmitter();
  @Output('onSearch') onSearch: EventEmitter<string> = new EventEmitter();

  search: string = '';

  onToggleViewMode(mode: string) {
    this.toggleView.emit(mode);
  }

  changeSearch(event: any) {
    this.search = event;
    this.onSearch.emit(this.search);
  }

  goCreate() {
    this.onNavigateCreate.emit(true);
  }
}
