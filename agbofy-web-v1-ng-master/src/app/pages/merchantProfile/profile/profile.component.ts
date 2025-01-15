import { IUser } from './../../../interfaces/IUser';
import { CommonModule } from '@angular/common';
import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzTagModule } from 'ng-zorro-antd/tag';
import { AuthService } from 'src/app/services/auth.service';
import { routeMap } from 'src/app/utils/routeMap';

@Component({
  selector: 'app-profile',
  standalone: true,
  imports: [CommonModule, NzTagModule, NzButtonModule],
  templateUrl: './profile.component.html',
  styleUrl: './profile.component.scss',
})
export class ProfileComponent {
  user!: IUser;
  pictureUrl: string =
    'https://ui-avatars.com/api/?background=ff7c41&color=fff&bold=true&name=';

  constructor(private _service: AuthService, private _router: Router) {
    this._service.getMerchantProfile().subscribe((response) => {
      console.log(response);
      this.user = response.data.user;

      if (this.user.firstName) {
        this.pictureUrl = this.pictureUrl + this.user.firstName.slice(0, 2);
      }
    });
  }

  onDeleteMerchantAccount() {
    this._router.navigate([routeMap.deleteAccount]);
  }
  goCGU() {
    this._router.navigate([routeMap.cgu]);
  }
  goEditPassword() {
    this._router.navigate([routeMap.editPassword]);
  }
}
