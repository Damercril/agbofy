import { Component } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { ActivatedRoute, Router } from '@angular/router';
import { sha512_256 } from 'js-sha512';
import { NzMessageService } from 'ng-zorro-antd/message';
import { AuthService } from 'src/app/services/auth.service';
import { ModalService } from 'src/app/services/modal.service';
import { UtilsService } from 'src/app/services/utils.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzFormModule } from 'ng-zorro-antd/form';

@Component({
    selector: 'app-change-password-page',
    templateUrl: './change-password-page.component.html',
    styleUrls: ['./change-password-page.component.scss'],
    standalone: true,
    imports: [
        FormsModule,
        NzFormModule,
        ReactiveFormsModule,
        NzGridModule,
        NzButtonModule,
        NzInputModule,
        NzWaveModule,
    ],
})
export class ChangePasswordPageComponent {
  token: string = '';
  form!: FormGroup;
  isLoading: boolean = false;
  passwordFieldType: string = 'password';
  constructor(
    private _activatedRoute: ActivatedRoute,
    private fb: FormBuilder,
    private _service: AuthService,
    private _messageService: NzMessageService,
    private _utilService: UtilsService,
    private _modalService: ModalService,
    private _router: Router
  ) {
    this._activatedRoute.params.subscribe((param) => {
      this.token = param['token'];
    });

    this.form = this.fb.group({
      password: new FormControl('', [Validators.required]),
      passwordConfirmation: new FormControl('', [Validators.required]),
    });
  }

  onSubmit() {
    const formRaw = this.form.getRawValue();

    if (formRaw.password.trim() !== formRaw.passwordConfirmation.trim()) {
      this._messageService.error('Les mots de passe ne correspondent pas');

      return;
    }

    if (this.token || this.token !== '') {
      this._utilService.RemoveToken();
      this._utilService.SetToken(this.token);
    }

    this.isLoading = true;
    const dataSend = {
      password: sha512_256(formRaw.password),
      passwordConfirmation: sha512_256(formRaw.passwordConfirmation),
    };

    this._service.submitChangePassword(dataSend).subscribe((response) => {
      if (
        response.statusCode === API_RESPONSE_STATUS.SUCCESS ||
        response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000
      ) {
        this.isLoading = false;
        this._modalService
          .successShopCreation(
            'Opération éffectuée',
            'Votre mot de passe a été mis à jour !'
          )
          .subscribe(() => {
            this._router.navigate([routeMap.auth.login]);
          });
      } else {
        this.isLoading = false;
        this._messageService.error(response.statusMessage);
      }
    });
  }

  togglePasswordVisibility() {
    if (this.passwordFieldType === 'password') {
      this.passwordFieldType = 'text';
    } else {
      this.passwordFieldType = 'password';
    }
  }
}
