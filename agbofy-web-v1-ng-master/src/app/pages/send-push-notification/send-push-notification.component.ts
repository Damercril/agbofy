import { CommonModule } from '@angular/common';
import { Component } from '@angular/core';
import {
  FormBuilder,
  FormControl,
  FormGroup,
  ReactiveFormsModule,
  Validators,
} from '@angular/forms';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzModalModule } from 'ng-zorro-antd/modal';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzSelectModule } from 'ng-zorro-antd/select';
import {
  NzUploadChangeParam,
  NzUploadFile,
  NzUploadModule,
} from 'ng-zorro-antd/upload';
import { getBase64 } from 'src/app/helpers/base64.convertor';
import { MarketingService } from 'src/app/services/marketing.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';

@Component({
  selector: 'app-send-push-notification',
  templateUrl: './send-push-notification.component.html',
  styleUrls: ['./send-push-notification.component.scss'],
  standalone: true,
  imports: [
    ReactiveFormsModule,
    NzGridModule,
    NzFormModule,
    NzInputModule,
    NzButtonModule,
    NzSelectModule,
    NzUploadModule,
    NzModalModule,
    CommonModule,
    NzIconModule,
  ],
})
export class SendPushNotificationComponent {
  form: FormGroup;
  isLoading: boolean = false;
  selectedImage: File | any;
  selectedIdentities: File[] = [];

  FileList: NzUploadFile[] = [];
  previewImage: string | undefined = '';
  previewVisible: boolean = false;

  CATEGORIES = [
    {
      label: 'Tout',
      value: 'ALL',
    },
    {
      label: 'Uniquement clients déja livrés',
      value: 'ALREADY_DELIVERED',
    },
    {
      label: 'Uniquement clients ayant des commandes en cours',
      value: 'COMMAND_PROCESSING',
    },
  ];
  constructor(
    private fb: FormBuilder,
    private _service: MarketingService,
    private _notificationService: NzNotificationService
  ) {
    this.form = this.fb.group({
      category: new FormControl('', [Validators.required]),
      title: new FormControl('', [Validators.required]),
      message: new FormControl('', [Validators.required]),
    });
  }

  handlePreview = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewImage = file.url || file['preview'];
    this.previewVisible = true;
  };

  handleImageChange(info: NzUploadChangeParam): void {
    if (info.file) {
      this.selectedImage = info.file.originFileObj as File;
    }
  }

  onSubmit() {
    const formRaw = this.form.getRawValue();
    const formData = new FormData();
    if (this.selectedImage) {
      formData.append('image', this.selectedImage);
    }
    formData.append('title', formRaw.title);
    formData.append('description', formRaw.description);
    formData.append('message', formRaw.message);

    this.isLoading = true;

    this._service.sendMarketingMessage(formData).subscribe({
      next: (response: any) => {
        if (
          response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 ||
          response.statusCode === API_RESPONSE_STATUS.SUCCESS
        ) {
          this.isLoading = false;
          this._notificationService.success(
            'Opération terminée',
            response.statusMessage
          );
          this.form.reset();
        } else {
          this.isLoading = false;
          this._notificationService.success(
            'Opération terminée',
            response.statusMessage
          );
        }
      },
      error: (error) => {
        this.isLoading = false;
        this._notificationService.error('Erreur', error.message);
      },
    });
  }
}
