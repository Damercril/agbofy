import { LOCAL_STORAGE_KEY } from './../../utils/constantes';
import { Component, Renderer2 } from '@angular/core';
import {
  NavigationEnd,
  NavigationStart,
  Router,
  RouterOutlet,
} from '@angular/router';
import { environment } from 'src/app/environments/environment';
import { IShop } from 'src/app/interfaces/IShop';
import { AuthService } from 'src/app/services/auth.service';
import { CurrentDatetimeService } from 'src/app/services/current-time.service';
import { ModalService } from 'src/app/services/modal.service';
import { ShopAccountService } from 'src/app/services/shop-account.service';
import { UtilsService } from 'src/app/services/utils.service';
import { merchantRouteMap } from 'src/app/utils/merchantRouteMap';
import { routeMap } from 'src/app/utils/routeMap';
import { NzMenuModule } from 'ng-zorro-antd/menu';
import { NzBreadCrumbModule } from 'ng-zorro-antd/breadcrumb';
import { NzDropDownModule } from 'ng-zorro-antd/dropdown';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { MenuItemComponent } from '../../shared/ui/ui/menu-item/menu-item.component';
import { NgStyle, NgFor, NgIf } from '@angular/common';
import { NzLayoutModule } from 'ng-zorro-antd/layout';
import { MarketingService } from 'src/app/services/marketing.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Title } from '@angular/platform-browser';

@Component({
  selector: 'app-admin-layout',
  templateUrl: './admin-layout.component.html',
  styleUrls: ['./admin-layout.component.scss'],
  standalone: true,
  imports: [
    NzLayoutModule,
    NgStyle,
    NgFor,
    MenuItemComponent,
    NzButtonModule,
    NzWaveModule,
    NgIf,
    NzIconModule,
    NzDropDownModule,
    NzBreadCrumbModule,
    RouterOutlet,
    NzMenuModule,
  ],
})
export class AdminLayoutComponent {
  isCollapsed = false;
  isLoading: boolean = false;
  parameterIcon: string = 'mingcute_settings-7-line.svg';

  MENU_LINKS = [
    {
      id: 1,
      title: 'Tableau de bord',
      icon: 'appstore',
      isDropdown: false,
      isActive: true,
      link: routeMap.dashboard,
    },
    {
      id: 2,
      title: 'Commandes',
      icon: 'book',
      isDropdown: false,
      isActive: false,
      link: routeMap.orders.list,
    },
    {
      id: 3,
      title: 'Mes produits',
      icon: 'shopping',
      isDropdown: false,
      isActive: false,
      link: routeMap.catalog.list,
    },
    {
      id: 4,
      title: 'Categories',
      icon: 'group',
      isDropdown: false,
      isActive: false,
      link: routeMap.category.list,
    },
    {
      id: 5,
      title: 'Mon application',
      icon: 'mobile',
      isDropdown: false,
      isActive: false,
      link: routeMap.myApplication.list,
    },
    {
      id: 6,
      title: 'Message Marketing',
      icon: 'project',
      isDropdown: false,
      isActive: false,
      link: routeMap.marketingMessage,
    },
    {
      id: 7,
      title: 'Inventaire',
      icon: 'stock',
      isDropdown: false,
      isActive: false,
      link: routeMap.inventory.list,
    },
    {
      id: 8,
      title: 'Livreurs',
      icon: 'user',
      isDropdown: false,
      isActive: false,
      link: routeMap.delivery.list,
    },
    {
      id: 9,
      title: 'Notifications',
      icon: 'bell',
      isDropdown: false,
      isActive: false,
      link: routeMap.notifications.list,
    },
    {
      id: 10,
      title: 'Assistance',
      icon: 'phone',
      isDropdown: false,
      isActive: false,
      link: routeMap.assistance.list,
    },
    {
      id: 11,
      title: " Heures d'ouvertures",
      icon: 'field-time',
      isDropdown: false,
      isActive: false,
      link: routeMap.works,
    },
    {
      id: 12,
      title: 'Parametres',
      icon: 'setting',
      isDropdown: false,
      isActive: false,
      link: routeMap.params,
    },
  ];

  isOpenNavbar: boolean = false;

  pictureUrl: string | any = 'https://ui-avatars.com/api/?name=';
  shop!: IShop;
  currentDatetime: Date | any;
  isPageChange: boolean = true;
  constructor(
    private _router: Router,
    private _authService: ShopAccountService,
    private _utilService: UtilsService,
    private dateTimeService: CurrentDatetimeService,
    private _modalService: ModalService,
    private _marketingService: MarketingService,
    private _notificationService: NzNotificationService,
    private _modal: ModalService,
    private _titleService: Title,
    private renderer: Renderer2
  ) {
    this._router.events.subscribe((event) => {
      if (event instanceof NavigationStart) {
        this.isPageChange = true;
      } else if (event instanceof NavigationEnd) {
        this.isPageChange = false;
      }
    });

    this.getProfileData();
  }
  ngOnInit(): void {
    const head = document.head;
    const favicon = this.renderer.createElement('link');

    if (this.shop.name) {
      this._titleService.setTitle(this.shop.name.fr!);
    }

    if (this.shop.favicon) {
      this.renderer.setAttribute(favicon, 'rel', 'icon');
      this.renderer.setAttribute(favicon, 'type', 'image/x-icon');
      this.renderer.setAttribute(favicon, 'href', this.shop.favicon);
      this.renderer.appendChild(head, favicon);
    }

    this.dateTimeService.currentDatetime$.subscribe((datetime) => {
      this.currentDatetime = datetime;
    });
  }

  getProfileData() {
    this._authService.profile$.subscribe({
      next: (response) => {
        this.shop = response;
        if (this.shop.image) {
          this.pictureUrl = this.shop.image;
        } else {
          this.pictureUrl = this.pictureUrl + this.shop.name.fr?.slice(0, 2);
        }
      },
      error: (error) => {
        // this._router.navigate([routeMap.auth.login]);
      },
    });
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
  goParameter() {}

  goLogout() {
    this._utilService.LogOut();
  }

  goToShopSelection() {
    this._modalService
      .successShopCreation(
        'Attention',
        'Vous êtes sur le point de quitter cette page vers la selection des boutiques. Continuez ?'
      )
      .subscribe((result) => {
        if (result.continue) {
          this._authService.disconnectShop({}).subscribe((response) => {
            if (response.data) {
              this._router.navigate([merchantRouteMap.dashboard]);
            }
          });
        }
      });
  }

  goSubscription() {
    this._router.navigate([routeMap.subscription]);
  }

  haveActiveSubscription() {
    const hasActiveElement =
      this.shop.subscriptions &&
      this.shop.subscriptions.some((item) => item.isActive);

    if (hasActiveElement) {
      return true;
    } else {
      return false;
    }
  }

  publishApp() {
    this.isLoading = true;
    this._modal.onPublish().subscribe((res) => {
      if (res.continue) {
        this._marketingService.publishMyApp(res.data).subscribe((response) => {
          this.isLoading = false;
          if (
            response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 ||
            response.statusCode === API_RESPONSE_STATUS.SUCCESS
          ) {
            this._modal
              .successShopCreation(
                'Application publiée',
                response.statusMessage
              )
              .subscribe((response) => {
                if (response.continue) {
                  window.location.reload();
                }
              });
          } else {
            this._notificationService.error('Erreur', response.statusMessage);
          }
        });
      }
    });
  }

  goProfileMerchand() {
    this._router.navigate([routeMap.merchantProfile]);
  }

  goSetting() {
    this._router.navigate([routeMap.params]);
  }
}
