import { Component, EventEmitter, Input, OnInit, Output } from '@angular/core';
import { Router } from '@angular/router';
import { routeMap } from 'src/app/utils/routeMap';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NgClass } from '@angular/common';

@Component({
    selector: 'app-menu-item',
    templateUrl: './menu-item.component.html',
    styleUrls: ['./menu-item.component.scss'],
    standalone: true,
    imports: [NgClass, NzIconModule]
})
export class MenuItemComponent implements OnInit {
  @Input('isActive') isActive: boolean = false;
  @Input('id') id: number | undefined;
  @Input('link') link: string = '';
  @Input('icon') icon: string = '';
  @Input('title') title: string = '';

  @Output() provideActiveLink = new EventEmitter<number>();
  protected readonly mappingRoutes = routeMap;
  constructor(private _router: Router) {}
  ngOnInit(): void {}

  goRoute(link: string) {
    this.provideActiveLink.emit(this.id);
    this._router.navigate([link]);
  }
}

