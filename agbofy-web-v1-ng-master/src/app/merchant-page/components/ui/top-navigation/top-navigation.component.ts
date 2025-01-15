import { CommonModule } from '@angular/common';
import { Component, EventEmitter, Input, Output } from '@angular/core';

@Component({
  selector: 'app-top-navigation',
  templateUrl: './top-navigation.component.html',
  styleUrls: ['./top-navigation.component.scss'],
  standalone: true,
  imports: [CommonModule],
})
export class TopNavigationComponent {
  @Input('activeMode') activeMode: string = 'LIST';
  @Output('toggleView') toggleView: EventEmitter<string> = new EventEmitter();
  @Output('onNavigateCreate') onNavigateCreate: EventEmitter<any> =
    new EventEmitter();

  onToggleViewMode(mode: string) {
    this.toggleView.emit(mode);
  }

  goCreate() {
    this.onNavigateCreate.emit(true);
  }
}
