import { Component, EventEmitter, Input, OnInit, Output } from '@angular/core';
import {
  FormBuilder,
  FormControl,
  FormGroup,
  Validators,
} from '@angular/forms';
import { NzUploadChangeParam, NzUploadFile, NzUploadModule } from 'ng-zorro-antd/upload';
import { NzMessageService } from 'ng-zorro-antd/message';
import { getBase64 } from 'src/app/helpers/base64.convertor';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
    selector: 'app-add-img-steps',
    templateUrl: './add-img-steps.component.html',
    styleUrls: ['./add-img-steps.component.scss'],
    standalone: true,
    imports: [
        NzUploadModule,
        NzButtonModule,
        NzWaveModule,
        NzIconModule,
    ],
})
export class AddImgStepsComponent implements OnInit {
  @Output('onGoNext') onGoNext = new EventEmitter<any>();
  @Output('onGoPrevious') onGoPrevious = new EventEmitter<any>();
  @Input('description') description: string = '';
  @Input('isLoading') isLoading: boolean = false;

  loading = false;
  selectedPicture: File | any;
  fileList: NzUploadFile[] = [];
  previewImage: string | undefined = '';
  previewVisible = false;

  constructor(private _fb: FormBuilder, private msg: NzMessageService) {}
  ngOnInit(): void {}

  goPrevious() {
    this.onGoPrevious.emit();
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

  goNextStep() {
    this.onGoNext.emit({
      formData: this.selectedPicture || null,
      formKey: 2,
    });
  }
}
