import {
  Component,
  ElementRef,
  EventEmitter,
  Input,
  Output,
  ViewChild,
} from '@angular/core';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';

@Component({
    selector: 'app-file-upload-button',
    templateUrl: './file-upload-button.component.html',
    styleUrls: ['./file-upload-button.component.scss'],
    standalone: true,
    imports: [NzIconModule, NzButtonModule],
})
export class FileUploadButtonComponent {
  @ViewChild('fileInput') fileInput: ElementRef | undefined;
  @Input('icon') icon: string = 'camera';
  @Output() fileSelected = new EventEmitter<File>();

  @Input('haveText') haveText: boolean = true;
  openFileInput() {
    this.fileInput?.nativeElement.click();
  }

  handleFileInput(event: Event) {
    const inputElement = event.target as HTMLInputElement;
    if (inputElement.files && inputElement.files.length > 0) {
      const selectedFile = inputElement.files[0];
      this.fileSelected.emit(selectedFile);
    }
  }
}
