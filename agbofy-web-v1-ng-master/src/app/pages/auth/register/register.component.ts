import { Component } from '@angular/core';
import {
  FormBuilder,
  FormControl,
  FormGroup,
  NonNullableFormBuilder,
  Validators,
  FormsModule,
  ReactiveFormsModule,
} from '@angular/forms';
import { Router } from '@angular/router';
import { sha512_256 } from 'js-sha512';
import { NzFormLayoutType, NzFormModule } from 'ng-zorro-antd/form';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Subscription } from 'rxjs';
import { AuthService } from 'src/app/services/auth.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { numericValidator } from 'src/app/utils/validators';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzDividerModule } from 'ng-zorro-antd/divider';

@Component({
  selector: 'app-register',
  templateUrl: './register.component.html',
  styleUrls: ['./register.component.scss'],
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
export class RegisterComponent {
  isLoading: boolean = false;
  form: FormGroup;
  private _subscription: Subscription = new Subscription();
  errorMessage: any;
  error: boolean = false;

  passwordFieldType: string = 'password';
  constructor(
    private _router: Router,
    private _fb: FormBuilder,
    private _notificationService: NzNotificationService,
    private _service: AuthService
  ) {
    this.form = this._fb.group({
      name: new FormControl('', [Validators.required]),
      phone: new FormControl('', [Validators.required, numericValidator()]),
      email: new FormControl('', [Validators.required, Validators.email]),
      password: new FormControl('', [Validators.required]),
      confirmPassword: new FormControl('', [Validators.required]),
    });
  }

  goLogin() {
    this._router.navigate([routeMap.auth.login]);
  }
  togglePasswordVisibility() {
    if (this.passwordFieldType === 'password') {
      this.passwordFieldType = 'text';
    } else {
      this.passwordFieldType = 'password';
    }
  }
  onSubmit() {
    const formRaw = this.form.getRawValue();

    this.isLoading = true;

    if (formRaw.password !== formRaw.confirmPassword) {
      this.handleError(
        'Erreur',
        'Le mot de passe et le mot de passe de confirmation ne correspondent pas'
      );
      return;
    }

    const dataSend = {
      name: formRaw.name,
      email: formRaw.email,
      password: sha512_256(formRaw.password),
      phone: formRaw.phone,
    };

    this._service.registerMerchand(dataSend).subscribe({
      next: (response: any) => {
        if (
          response.statusCode === API_RESPONSE_STATUS.SUCCESS ||
          response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000
        ) {
          this.handleSuccess();
        } else {
          this.handleError('Erreur', response.data);
        }
      },
      error: (error: any) => {
        this.handleError();
      },
      complete: () => {
        this.isLoading = false;
      },
    });
  }

  handleSuccess() {
    this._router.navigate([routeMap.auth.login]).then(() => {
      this._notificationService.success(
        'Opération effectuée',
        'Votre compte a été créé avec succès'
      );
    });
  }

  handleError(
    title: string = 'Erreur',
    description: string = 'Une erreur est survenue'
  ) {
    this.isLoading = false;
    this._notificationService.error(title, description);
  }
}
