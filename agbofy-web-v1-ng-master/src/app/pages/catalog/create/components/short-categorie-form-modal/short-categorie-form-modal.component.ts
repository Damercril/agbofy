import { Component } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { NzModalRef } from 'ng-zorro-antd/modal';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzUploadFile, NzUploadChangeParam, NzUploadModule } from 'ng-zorro-antd/upload';
import { getBase64 } from 'src/app/helpers/base64.convertor';
import { CategorieService } from 'src/app/services/categorie.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';

@Component({
    selector: 'app-short-categorie-form-modal',
    templateUrl: './short-categorie-form-modal.component.html',
    styleUrls: ['./short-categorie-form-modal.component.scss'],
    standalone: true,
    imports: [
        FormsModule,
        ReactiveFormsModule,
        NzGridModule,
        NzFormModule,
        NzButtonModule,
        NzInputModule,
        NzUploadModule,
        NzWaveModule,
    ],
})
export class ShortCategorieFormModalComponent {
  form: FormGroup;
  isLoading: boolean = false;
  selectedPicture: File | any;
  fileList: NzUploadFile[] = [];
  previewImage: string | undefined = '';
  previewVisible = false;

  constructor(
    private fb: FormBuilder,
    private _service: CategorieService,
    private _notificationService: NzNotificationService,
    private modalRef: NzModalRef
  ) {
    this.form = this.fb.group({
      name: new FormControl('', [Validators.required]),
    });
  }

  handlePreview = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewImage = file.url || file['preview'];
    this.previewVisible = true;
  };

  handleChange(info: NzUploadChangeParam): void {
    if (info.file) {
      this.selectedPicture = info.file.originFileObj as File;
    }
  }

  onSubmit() {
    const formData = new FormData();
    this.isLoading = true;
    if (this.selectedPicture) {
      formData.append('image', this.selectedPicture);
    }

    const formRaw = this.form.getRawValue();

    formData.append('name', formRaw.name);

    this._service.create(formData).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this._notificationService.success(
            'Opération éffectué',
            'Catégorie a été ajoutée'
          );

          this.modalRef.close({
            continue: true,
          });
        } else {
          this.isLoading = false;

          this._notificationService.error(
            'Echec opération',
            'La création de la catégorie a échouée'
          );
        }
      },
      error: (error: any) => {
        this.isLoading = false;
        this._notificationService.error(
          'Echec opération',
          'La création de la catégorie a échouée'
        );
      },
    });
  }
  onCancel() {
    this.modalRef.close();
  }
}
