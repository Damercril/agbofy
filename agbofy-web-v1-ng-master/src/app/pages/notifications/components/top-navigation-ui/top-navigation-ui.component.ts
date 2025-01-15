import { Component } from '@angular/core';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
  selector: 'app-top-navigation-ui',
  templateUrl: './top-navigation-ui.component.html',
  styleUrls: ['./top-navigation-ui.component.scss'],
  standalone: true,
  imports: [NzButtonModule],
})
export class TopNavigationUIComponent {}
