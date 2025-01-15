import { Component, OnInit } from '@angular/core';
import { Router, RouterOutlet } from '@angular/router';
import { IUser } from 'src/app/interfaces/IUser';
import { AuthService } from 'src/app/services/auth.service';
import { CurrentDatetimeService } from 'src/app/services/current-time.service';
import { UtilsService } from 'src/app/services/utils.service';
import { merchantRouteMap } from 'src/app/utils/merchantRouteMap';
import { routeMap } from 'src/app/utils/routeMap';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzMenuModule } from 'ng-zorro-antd/menu';
import { NzBreadCrumbModule } from 'ng-zorro-antd/breadcrumb';
import { NgStyle } from '@angular/common';
import { NzDropDownModule } from 'ng-zorro-antd/dropdown';
import { NzLayoutModule } from 'ng-zorro-antd/layout';

@Component({
    selector: 'app-admin-account-layout',
    templateUrl: './admin-account-layout.component.html',
    styleUrls: ['./admin-account-layout.component.scss'],
    standalone: true,
    imports: [
        NzLayoutModule,
        NzDropDownModule,
        NgStyle,
        NzBreadCrumbModule,
        RouterOutlet,
        NzMenuModule,
        NzButtonModule,
    ],
})
export class AdminAccountLayoutComponent implements OnInit {
  isCollapsed = false;
  parameterIcon: string = 'mingcute_settings-7-line.svg';
  merchantUser!: IUser;
  MENU_LINKS = [
    {
      id: 1,
      title: 'Accueil',
      icon: 'accueil.svg',
      isDropdown: false,
      isActive: true,
      link: merchantRouteMap.dashboard,
    },
    {
      id: 2,
      title: 'Mes boutiques',
      icon: 'catalogue.svg',
      isDropdown: false,
      isActive: false,
      link: merchantRouteMap.shops.list,
    },
  ];

  isOpenNavbar: boolean = false;
  pictureUrl: string | any = 'https://ui-avatars.com/api/?name=';
  currentDatetime: Date | any;
  constructor(
    private _router: Router,
    private _authService: AuthService,
    private _utilService: UtilsService,
    private dateTimeService: CurrentDatetimeService
  ) {}
  ngOnInit(): void {
    this.dateTimeService.currentDatetime$.subscribe((datetime) => {
      this.currentDatetime = datetime;
    });

    this.getProfileData();
  }
  toggleNavbar() {
    this.isOpenNavbar = !this.isOpenNavbar;
  }

  handleMenuChange(event: any) {
    const activeMenuId = event;
    this.setMenuActiveById(activeMenuId);
  }

  setMenuActiveById(menuId: number) {
    this.MENU_LINKS.forEach((menu) => {
      menu.isActive = menu.id === menuId;
    });
  }

  getProfileData() {
    this._authService.getMerchantProfile().subscribe({
      next: (response) => {
        this.merchantUser = response.data.user;

        if (this.merchantUser.avatar) {
          // this.pictureUrl =
          //   environment.baseUrl + '/ressources/file/' + this.merchantUser.image.id;
          this.pictureUrl =
            this.pictureUrl + this.merchantUser?.firstName?.slice(0, 2);
        } else {
          this.pictureUrl =
            this.pictureUrl + this.merchantUser?.firstName?.slice(0, 2);
        }
      },
      error: (err: any) => {},
    });
  }
  goParameter() {}

  goProfile() {
    this._router.navigate([merchantRouteMap.profile.index]);
  }

  goLogout() {
    this._utilService.LogOut();
  }
}
