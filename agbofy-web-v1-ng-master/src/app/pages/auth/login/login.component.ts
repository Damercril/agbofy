import { Component, OnInit } from '@angular/core';
import {
  FormGroup,
  FormBuilder,
  Validators,
  FormsModule,
  ReactiveFormsModule,
} from '@angular/forms';
import { Router, ActivatedRoute } from '@angular/router';
import { sha512_256 } from 'js-sha512';
import { NzMessageService } from 'ng-zorro-antd/message';
import { Subscription } from 'rxjs';
import { IResponse } from 'src/app/interfaces/iresponse';
import { FacadeService } from 'src/app/services/facade.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { merchantRouteMap } from 'src/app/utils/merchantRouteMap';
import { routeMap } from 'src/app/utils/routeMap';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzDividerModule } from 'ng-zorro-antd/divider';

@Component({
  selector: 'app-login',
  templateUrl: './login.component.html',
  styleUrls: ['./login.component.scss'],
  standalone: true,
  imports: [
    FormsModule,
    NzFormModule,
    ReactiveFormsModule,
    NzGridModule,
    NzButtonModule,
    NzInputModule,
    NzWaveModule,
    NzDividerModule,
  ],
})
export class LoginComponent implements OnInit {
  checked = true;
  form: FormGroup;
  isLoading: boolean = false;
  passwordError: string | null = null;
  emailError: string | null = null;

  private _subscription: Subscription = new Subscription();
  errorMessage: any;
  error: boolean = false;

  passwordFieldType: string = 'password';

  constructor(
    private fb: FormBuilder,
    private _router: Router,
    private facadeServices: FacadeService,
    private activatedRoute: ActivatedRoute,
    private _messageService: NzMessageService
  ) {
    this.form = this.fb.group({
      email: ['', [Validators.required, Validators.email]],
      password: ['', [Validators.required]],
    });
  }

  ngOnInit() {}

  onSubmit() {
    this.isLoading = true;
    const formRaw = this.form.getRawValue();
    const dataSend = {
      login: formRaw.email,
      password: sha512_256(formRaw.password),
    };

    this.onLoginAdmin(dataSend);
  }

  private onLoginAdmin(dataSend: any) {
    this._subscription.add(
      this.facadeServices.loginAdmin(dataSend).subscribe({
        next: (res: IResponse<any>) => {
          this.responseAfterLogin(res);
        },
        error: (err: any) => {
          this.isLoading = false;
          this.error = true;
          this.errorMessage = err.statusMessage;
        },
      })
    );
  }

  private responseAfterLogin(res: IResponse<any>) {
    this.isLoading = false;
    if (res.statusCode === API_RESPONSE_STATUS.SUCCESS) {
      //Naviguer vers le compte marchand
      const uriStart = merchantRouteMap.dashboard;
      const returnUrl =
        this.activatedRoute.snapshot.queryParamMap.get('returnUrl') ?? uriStart;
      this._router.navigate([returnUrl]);
    } else if (res?.statusCode === API_RESPONSE_STATUS.INVALID_DATA) {
      this.error = true;
      this.errorMessage = res.statusMessage;
      this._messageService.error('Information de connexion non reconnu');
    } else if (res?.statusCode === 443) {
      this.error = true;
      this.errorMessage = res.statusMessage;
      this._messageService.error('Mot de passe ou email incorrecte !');
    } else {
      this.error = true;
      this.errorMessage = res.statusMessage;
      this._messageService.error(res.statusMessage);
    }
  }

  togglePasswordVisibility() {
    if (this.passwordFieldType === 'password') {
      this.passwordFieldType = 'text';
    } else {
      this.passwordFieldType = 'password';
    }
  }

  goPasswordForgot() {
    this._router.navigate([routeMap.auth.forgot]);
  }

  goRegister() {
    this._router.navigate([routeMap.auth.register]);
  }
}
