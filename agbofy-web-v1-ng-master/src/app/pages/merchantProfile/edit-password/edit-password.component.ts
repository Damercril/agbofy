import { NgFor, NgIf } from '@angular/common';
import { Component } from '@angular/core';
import {
  FormBuilder,
  FormControl,
  FormGroup,
  ReactiveFormsModule,
  Validators,
} from '@angular/forms';
import { sha512_256 } from 'js-sha512';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { MerchantShopService } from 'src/app/services/merchant-shop.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';

@Component({
  selector: 'app-edit-password',
  standalone: true,
  imports: [
    NzGridModule,
    NzButtonModule,
    NzFormModule,
    NzInputModule,
    ReactiveFormsModule,
    NzIconModule,
    NgIf,
    NgFor,
  ],
  templateUrl: './edit-password.component.html',
  styleUrl: './edit-password.component.scss',
})
export class EditPasswordComponent {
  form: FormGroup;
  isLoading: boolean = false;
  currentPasswordType: string = 'password';
  constructor(
    private fb: FormBuilder,
    private _service: MerchantShopService,
    private _notificationService: NzNotificationService
  ) {
    this.form = this.fb.group({
      currentPassword: new FormControl('', [Validators.required]),
      password: new FormControl('', [Validators.required]),
      confirmPassword: new FormControl('', [Validators.required]),
    });
  }

  toggleCurrentPasswordView() {
    this.currentPasswordType =
      this.currentPasswordType === 'password' ? 'text' : 'password';
    console.log(this.currentPasswordType);
  }

  onSubmit() {
    this.isLoading = true;
    const formRaw = this.form.getRawValue();
    const dataSend = {
      password: sha512_256(formRaw.password),
      confirmPassword: sha512_256(formRaw.confirmPassword),
    };

    this._service.updatePassword(dataSend).subscribe({
      next: (response) => {
        console.log(response);
        if (
          response.statusCode === API_RESPONSE_STATUS.SUCCESS ||
          response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000
        ) {
          this._notificationService.success(
            'Opération terminée',
            response.statusMessage || 'Mot de passe mis à jour'
          );
          this.form.reset();
          this.isLoading = false;
        } else {
          this.isLoading = false;
          this._notificationService.error('Erreur', response.statusMessage);
        }
      },
      error: (error) => {
        this.isLoading = false;
        this._notificationService.error(
          'Erreur',
          'Erreur de connexion au serveur'
        );
      },
    });
  }
}
