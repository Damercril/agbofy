import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { routeMap } from 'src/app/utils/routeMap';

@Component({
  selector: 'app-not-found',
  standalone: true,
  imports: [],
  templateUrl: './not-found.component.html',
  styleUrl: './not-found.component.scss',
})
export class NotFoundComponent {
  constructor(private router: Router) {}

  goDashboard() {
    this.router.navigate([routeMap.dashboard]);
  }
}
