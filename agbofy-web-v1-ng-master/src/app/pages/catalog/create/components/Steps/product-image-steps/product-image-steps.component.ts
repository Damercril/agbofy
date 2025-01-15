import { Component, EventEmitter, Input, Output } from '@angular/core';
import { NzMessageService } from 'ng-zorro-antd/message';
import { NzUploadChangeParam, NzUploadFile, NzUploadModule } from 'ng-zorro-antd/upload';
import { Observable, Observer } from 'rxjs';
import { getBase64 } from 'src/app/helpers/base64.convertor';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NgStyle, NgIf } from '@angular/common';
import { NzModalModule } from 'ng-zorro-antd/modal';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
    selector: 'app-product-image-steps',
    templateUrl: './product-image-steps.component.html',
    styleUrls: ['./product-image-steps.component.scss'],
    standalone: true,
    imports: [
        NzUploadModule,
        NzButtonModule,
        NzIconModule,
        NzModalModule,
        NgStyle,
        NzWaveModule,
        NgIf,
    ],
})
export class ProductImageStepsComponent {
  @Output('goNextStep') goNextStep = new EventEmitter<any>();
  @Output('onGoPrevious') onGoPrevious = new EventEmitter<any>();
  loading = false;
  @Input('finalStep') finalStep: boolean = false;
  @Input('isLoading') isLoading: boolean = false;
  selectedAvatar: File | any;
  selectedIdentities: File[] = [];

  FileList: NzUploadFile[] = [];
  previewImage: string | undefined = '';
  previewVisible: boolean = false;

  constructor(private msg: NzMessageService) {}

  handlePreview = async (file: NzUploadFile): Promise<void> => {
    if (!file.url && !file['preview']) {
      file['preview'] = await getBase64(file.originFileObj!);
    }
    this.previewImage = file.url || file['preview'];
    this.previewVisible = true;
  };

  handleImageChange(info: NzUploadChangeParam): void {
    const fileList = [...info.fileList];

    // Update the identityFileList based on the status of each file
    this.FileList = fileList.map((file) => {
      if (file.response) {
        return { ...file, url: file.response.url };
      }
      return file;
    });

    // Remove files that are in 'removed' status
    this.FileList = this.FileList.filter((file) => file.status !== 'removed');
  }

  goNext() {
    this.goNextStep.emit({
      formKey: 2,
      productImages: this.FileList,
    });
  }
  goPrevious() {
    this.onGoPrevious.emit();
  }
}
