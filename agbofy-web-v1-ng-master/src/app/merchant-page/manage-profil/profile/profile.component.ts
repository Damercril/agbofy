import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { IShop } from 'src/app/interfaces/IShop';
import { IUser } from 'src/app/interfaces/IUser';
import { AuthService } from 'src/app/services/auth.service';
import { merchantRouteMap } from 'src/app/utils/merchantRouteMap';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzTableModule } from 'ng-zorro-antd/table';
import { NgStyle, NgIf, NgFor } from '@angular/common';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
    selector: 'app-profile',
    templateUrl: './profile.component.html',
    styleUrls: ['./profile.component.scss'],
    standalone: true,
    imports: [
        NzButtonModule,
        NzWaveModule,
        NgStyle,
        NgIf,
        NzTableModule,
        NgFor,
        NzIconModule,
    ],
})
export class ProfileComponent {
  shops: IShop[] = [];
  merchantUser!: IUser;
  pictureUrl: string | any = 'https://ui-avatars.com/api/?name=';

  constructor(private _service: AuthService, private _router: Router) {
    this.getProfileData();
  }

  getProfileData() {
    this._service.getMerchantProfile().subscribe({
      next: (response) => {
        this.merchantUser = response.data.user;
        this.shops = response.data.shops;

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

  goDashboard() {
    this._router.navigate([merchantRouteMap.dashboard]);
  }
}
