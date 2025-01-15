import { Component } from '@angular/core';
import {
  FormBuilder,
  FormControl,
  FormGroup,
  Validators,
  FormsModule,
  ReactiveFormsModule,
} from '@angular/forms';
import { Router } from '@angular/router';
import { NzMessageService } from 'ng-zorro-antd/message';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { IDeliveryMan } from 'src/app/interfaces/idelivery-man';
import { DeliveryManService } from 'src/app/services/delivery-man.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { numericValidator } from 'src/app/utils/validators';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { SimpleBackNavigationComponent } from '../../../shared/simple-back-navigation/simple-back-navigation.component';

@Component({
  selector: 'app-edit-delivery-drivers',
  templateUrl: './edit-delivery-drivers.component.html',
  styleUrls: ['./edit-delivery-drivers.component.scss'],
  standalone: true,
  imports: [
    SimpleBackNavigationComponent,
    FormsModule,
    ReactiveFormsModule,
    NzGridModule,
    NzFormModule,
    NzInputModule,
    NzButtonModule,
    NzSelectModule,
    NzWaveModule,
  ],
})
export class EditDeliveryDriversComponent {
  form: FormGroup;
  isLoading: boolean = false;
  deliveryMan!: IDeliveryMan;
  constructor(
    private msg: NzMessageService,
    private fb: FormBuilder,
    private _router: Router,
    private _service: DeliveryManService,
    private _notificationService: NzNotificationService
  ) {
    this._service.deliveryMan$.subscribe((response) => {
      this.deliveryMan = response;
    });

    this.form = this.fb.group({
      lastName: new FormControl(this.deliveryMan.lastName, [
        Validators.required,
      ]),
      firstName: new FormControl(this.deliveryMan.firstName, [
        Validators.required,
      ]),
      email: new FormControl(this.deliveryMan.email, []),
      gender: new FormControl(this.deliveryMan.gender, []),
      phone: new FormControl(this.deliveryMan.phone, [
        Validators.required,
        numericValidator(),
      ]),
    });
  }

  goBack() {
    this._router.navigate([routeMap.delivery.list]);
  }

  onSubmit() {
    const dataSend = { ...this.form.getRawValue() };
    dataSend.online = true;
    this.isLoading = true;
    this._service.editOne(this.deliveryMan.id, dataSend).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this.isLoading = false;
          this._router.navigate([routeMap.delivery.list]).then(() => {
            this._notificationService.success(
              'Opération éffectué',
              'Le livreur a été mis a jour'
            );
          });
        } else {
          this.isLoading = false;

          this._notificationService.error(
            'Echec opération',
            'La modification du livreur a échouée'
          );
        }
      },
      error: (error: any) => {
        this.isLoading = false;
        this._notificationService.error(
          'Echec opération',
          'La modification du livreur a échouée'
        );
      },
    });
  }
}
