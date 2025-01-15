import { DeliveryManService } from '../../../services/delivery-man.service';
import { numericValidator } from 'src/app/utils/validators';
import { Component } from '@angular/core';
import { Observable, Observer } from 'rxjs';

import { NzMessageService } from 'ng-zorro-antd/message';
import {
  NzUploadChangeParam,
  NzUploadFile,
  NzUploadModule,
} from 'ng-zorro-antd/upload';
import {
  FormBuilder,
  FormControl,
  FormGroup,
  Validators,
  FormsModule,
  ReactiveFormsModule,
} from '@angular/forms';
import { getBase64 } from 'src/app/helpers/base64.convertor';
import { routeMap } from 'src/app/utils/routeMap';
import { Router } from '@angular/router';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NgStyle } from '@angular/common';
import { NzModalModule } from 'ng-zorro-antd/modal';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { SimpleBackNavigationComponent } from '../../../shared/simple-back-navigation/simple-back-navigation.component';
@Component({
  selector: 'app-add-delivery-drivers',
  templateUrl: './add-delivery-drivers.component.html',
  styleUrls: ['./add-delivery-drivers.component.scss'],
  standalone: true,
  imports: [
    SimpleBackNavigationComponent,
    FormsModule,
    ReactiveFormsModule,
    NzUploadModule,
    NzIconModule,
    NzButtonModule,
    NzModalModule,
    NgStyle,
    NzGridModule,
    NzFormModule,
    NzInputModule,
    NzSelectModule,
    NzWaveModule,
  ],
})
export class AddDeliveryDriversComponent {
  isLoading = false;
  form!: FormGroup;
  selectedAvatar: File | any;
  selectedIdentities: File[] = [];

  fileList: NzUploadFile[] = [];
  identityFileList: NzUploadFile[] = [];
  previewImage: string | undefined = '';
  previewVisible = false;
  previewIdentityVisible: boolean = false;
  idFileList: NzUploadFile[] = [];
  previewIdImage: string | undefined = '';
  previewIdVisible = false;

  constructor(
    private msg: NzMessageService,
    private fb: FormBuilder,
    private _router: Router,
    private _service: DeliveryManService,
    private _notificationService: NzNotificationService
  ) {
    this.form = this.fb.group({
      lastName: new FormControl('', [Validators.required]),
      firstName: new FormControl('', [Validators.required]),
      email: new FormControl('', []),
      gender: new FormControl('', []),
      phone: new FormControl('', [Validators.required, numericValidator()]),
      avatar: new FormControl(),
    });
  }

  handlePreview = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewImage = file.url || file['preview'];
    this.previewVisible = true;
  };

  handlePreviewIdentity = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewIdImage = file.url || file['preview'];
    this.previewIdVisible = true;
  };

  handleImageChange(info: NzUploadChangeParam): void {
    if (info.file) {
      this.selectedAvatar = info.file.originFileObj as File;
    }
  }

  handleImageChangeIdentity(info: NzUploadChangeParam): void {
    const fileList = [...info.fileList];

    // Update the identityFileList based on the status of each file
    this.identityFileList = fileList.map((file) => {
      if (file.response) {
        return { ...file, url: file.response.url };
      }
      return file;
    });

    // Remove files that are in 'removed' status
    this.identityFileList = this.identityFileList.filter(
      (file) => file.status !== 'removed'
    );
  }

  beforeUpload = (file: NzUploadFile): boolean => {
    // Always return false to prevent actual upload
    return false;
  };
  onSubmit() {
    const formData = new FormData();
    this.isLoading = true;
    const formRaw = this.form.getRawValue();
    formData.append('lastName', formRaw.lastName);
    formData.append('firstName', formRaw.firstName);
    formData.append('phone', formRaw.phone);
    if (formRaw.email) {
      formData.append('email', formRaw.email);
    }
    if (formRaw.gender) {
      formData.append('gender', formRaw.gender);
    }

    if (formRaw.avatar) {
      formData.append('avatar', formRaw.avatar);
    }

    this.identityFileList.forEach((file) => {
      let identity = file.originFileObj;
      formData.append('identities', identity as File);
    });

    this._service.create(formData).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this.isLoading = false;
          this._router.navigate([routeMap.delivery.list]).then(() => {
            this._notificationService.success(
              'Opération éffectué',
              'Le livreur a été enregistrer'
            );
          });
        } else {
          this.isLoading = false;

          this._notificationService.error(
            'Echec opération',
            'La création du livreur a échouée'
          );
        }
      },
      error: (error: any) => {
        this.isLoading = false;
        this._notificationService.error(
          'Echec opération',
          'La création du livreur a échouée'
        );
      },
    });
  }

  goBack() {
    this._router.navigate([routeMap.delivery.list]);
  }
}
