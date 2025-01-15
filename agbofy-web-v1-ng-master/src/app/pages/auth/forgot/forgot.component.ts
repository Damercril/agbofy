import { Component } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { Subscription } from 'rxjs';
import { ActivatedRoute, Router } from '@angular/router';
import { FacadeService } from '../../../services/facade.service';
import { NzMessageService } from 'ng-zorro-antd/message';
import { sha512_256 } from 'js-sha512';
import { IResponse } from '../../../interfaces/iresponse';
import { API_RESPONSE_STATUS } from '../../../utils/enum';
import { merchantRouteMap } from '../../../utils/merchantRouteMap';
import { routeMap } from '../../../utils/routeMap';
import { AuthService } from 'src/app/services/auth.service';
import { ModalService } from 'src/app/services/modal.service';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzFormModule } from 'ng-zorro-antd/form';

@Component({
    selector: 'app-forgot',
    templateUrl: './forgot.component.html',
    styleUrls: ['./forgot.component.scss'],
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
export class ForgotComponent {
  form: FormGroup;
  isLoading: boolean = false;

  private _subscription: Subscription = new Subscription();
  errorMessage: any;
  error: boolean = false;

  constructor(
    private fb: FormBuilder,
    private _router: Router,
    private _messageService: NzMessageService,
    private _authService: AuthService,
    private _modalService: ModalService
  ) {
    this.form = this.fb.group({
      email: new FormControl('', [Validators.required, Validators.email]),
    });
  }

  ngOnInit() {}

  onSubmit() {
    this.isLoading = true;
    const formRaw = this.form.getRawValue();
    const dataSend = {
      login: formRaw.email,
    };

    this.handleSubmit(dataSend);
  }

  private handleSubmit(dataSend: any) {
    this._subscription.add(
      this._authService.requestChange(dataSend).subscribe({
        next: (res: IResponse<any>) => {
          this.responseAfterData(res);
        },
        error: (err: any) => {
          this.isLoading = false;
          this.error = true;
          this.errorMessage = err.statusMessage;
        },
      })
    );
  }

  private responseAfterData(res: IResponse<any>) {
    this.isLoading = false;
    if (res.statusCode === API_RESPONSE_STATUS.SUCCESS) {
      this._modalService
        .successShopCreation(
          'Opération éffectuée',
          'Un mail vient de vous êtres transmis.Veuillez vérifier votre boite de reception'
        )
        .subscribe(() => {
          this._router.navigate([routeMap.auth.login]);
        });
    } else if (res.statusCode === API_RESPONSE_STATUS.ACCOUNT_NOT_FOUND) {
      this.error = true;
      this.errorMessage = res.data;
      this._messageService.error(res.data);
    } else {
      this.error = true;
      this.errorMessage = res.statusMessage;
      this._messageService.error(res.statusMessage);
    }
  }

  goLogin() {
    this._router.navigate([routeMap.auth.login]);
  }
}
