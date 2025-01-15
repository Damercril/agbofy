import { Component } from '@angular/core';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
    selector: 'app-back-top-bar',
    templateUrl: './back-top-bar.component.html',
    styleUrls: ['./back-top-bar.component.scss'],
    standalone: true,
    imports: [NzButtonModule, NzIconModule],
})
export class BackTopBarComponent {
  goBack() {
    window.history.back();
  }
}
