import { Component } from '@angular/core';
import { PageInProgressComponent } from 'src/app/shared/page-in-progress/page-in-progress.component';

@Component({
  selector: 'app-inventory-home',
  templateUrl: './inventory-home.component.html',
  styleUrls: ['./inventory-home.component.scss'],
  standalone: true,
  imports: [PageInProgressComponent],
})
export class InventoryHomeComponent {}
