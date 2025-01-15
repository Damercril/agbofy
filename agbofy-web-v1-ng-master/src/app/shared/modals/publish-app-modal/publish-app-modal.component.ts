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
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzModalModule, NzModalRef } from 'ng-zorro-antd/modal';
import {
  NzUploadChangeParam,
  NzUploadFile,
  NzUploadModule,
} from 'ng-zorro-antd/upload';
import { getBase64 } from 'src/app/helpers/base64.convertor';
import { IShop } from 'src/app/interfaces/IShop';
import { ShopAccountService } from 'src/app/services/shop-account.service';
import { PublishAppStepperComponent } from '../publish-app-stepper/publish-app-stepper.component';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzNotificationService } from 'ng-zorro-antd/notification';

@Component({
  selector: 'app-publish-app-modal',
  standalone: true,
  imports: [
    NzGridModule,
    ReactiveFormsModule,
    NzInputModule,
    NzButtonModule,
    NzModalModule,
    NzSelectModule,
    NzUploadModule,
    NzFormModule,
    NzGridModule,
    CommonModule,
    PublishAppStepperComponent,
  ],
  templateUrl: './publish-app-modal.component.html',
  styleUrl: './publish-app-modal.component.scss',
})
export class PublishAppModalComponent {
  fileList: NzUploadFile[] = [];
  selectedLogo: File | any;
  selectedCover: File | any;
  previewImage: string | undefined = '';
  previewVisible = false;
  previewScreenShots: string | undefined = '';
  previewScreenShotsVisible = false;
  isLoading: boolean = false;
  form: FormGroup;
  fileFaviconList: NzUploadFile[] = [];
  fileLogoList: NzUploadFile[] = [];
  screenshotFileList: NzUploadFile[] = [];
  shop!: IShop;
  step: number = 1;
  nameCharacterCount = 0;
  resumeCharacterCount = 0;
  descriptionCharacterCount = 0;
  formError: boolean = false;
  constructor(
    private fb: FormBuilder,
    private _service: ShopAccountService,
    private _modalRef: NzModalRef,
    private notificationService: NzNotificationService
  ) {
    this._service.profile$.subscribe((response) => {
      this.shop = response;
    });

    this.renderImages();
    this.form = this.fb.group({
      name: new FormControl(this.shop.name.fr, [
        Validators.required,
        Validators.maxLength(30),
      ]),
      resume: new FormControl('', [
        Validators.required,
        Validators.maxLength(80),
      ]),
      description: new FormControl('', [
        Validators.required,
        Validators.maxLength(4000),
      ]),
      comment: new FormControl('', []),
    });
  }

  handlePreview = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewImage = file.url || file['preview'];
    this.previewVisible = true;
  };
  handlePreviewScreenShots = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewScreenShots = file.url || file['preview'];
    this.previewScreenShotsVisible = true;
  };

  handleChangeScreenShots(info: NzUploadChangeParam): void {
    if (info.file) {
      this.selectedCover = info.file.originFileObj as File;
    }
  }
  handleImageChange(info: NzUploadChangeParam): void {
    if (info.file) {
      this.selectedLogo = info.file.originFileObj as File;
    }
  }

  renderImages() {
    if (this.shop.image !== null && this.shop.image !== undefined) {
      this.fileLogoList.push({
        uid: '1234',
        name: 'logo.png',
        status: 'done',
        url: this.shop.image,
      });
    }

    if (this.shop.favicon !== null && this.shop.favicon !== undefined) {
      this.fileFaviconList.push({
        uid: '1',
        name: 'favicon.png',
        status: 'done',
        url: this.shop.favicon,
      });
    }
    if (this.shop.splash !== null && this.shop.splash !== undefined) {
      this.fileList.push({
        uid: '1',
        name: 'splashscreen.png',
        status: 'done',
        url: this.shop.splash.image!,
      });
    }
  }

  onClose() {
    if (this.step === 1) {
      this._modalRef.close();
    }

    this.step--;
  }
  onSubmit() {
    if (this.step <= 2) {
      this.step++;
      return;
    }

    this.isLoading = true;
    if (this.form.invalid) {
      this.formError = true;
      this.notificationService.error(
        'Erreur',
        "Veuillez remplir tout les champs précédés d'une étoile"
      );
      this.isLoading = false;
      return;
    }

    const formData = new FormData();
    const formRaw = this.form.getRawValue();
    formData.append('title', formRaw.name);
    formData.append('description', formRaw.description);
    formData.append('briefDescription', formRaw.resume);

    if (formRaw.comment) {
      formData.append('comment', formRaw.comment);
    }

    if (this.selectedLogo) {
      formData.append('logo', this.selectedLogo);
    }
    if (!this.selectedLogo && this.fileList.length >= 1) {
      const file: NzUploadFile = this.fileList[0];

      console.log(file.originFileObj);
      // Vérifiez si le fichier est une instance de Blob avant d'ajouter à formData
      if (file.originFileObj instanceof Blob) {
        formData.append('logo', file.originFileObj);
      }
    }

    if (this.selectedCover) {
      formData.append('cover', this.selectedCover);
    }

    
    this._modalRef.close({
      data: formData,
      continue: true,
    });
  }

  onNameChange(event: Event) {
    if (this.form) {
      const nameControl = this.form.get('name');
      if (nameControl) {
        const target = event.target as HTMLInputElement;
        const value = target.value;
        this.nameCharacterCount = value.length;
      }
    }
  }

  onResumeChange(event: Event) {
    if (this.form) {
      const control = this.form.get('resume');
      if (control) {
        const target = event.target as HTMLInputElement;
        const value = target.value;
        this.resumeCharacterCount = value.length;
      }
    }
  }

  onDescriptionChange(event: Event) {
    if (this.form) {
      const control = this.form.get('description');
      if (control) {
        const target = event.target as HTMLInputElement;
        const value = target.value;
        this.descriptionCharacterCount = value.length;
      }
    }
  }
}
