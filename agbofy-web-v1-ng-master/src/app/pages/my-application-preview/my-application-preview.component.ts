import { Component } from '@angular/core';
import { DeviceEmulatorComponent } from 'src/app/shared/device-emulator/device-emulator.component';

@Component({
  selector: 'app-my-application-preview',
  templateUrl: './my-application-preview.component.html',
  styleUrls: ['./my-application-preview.component.scss'],
  standalone: true,
  imports: [DeviceEmulatorComponent],
})
export class MyApplicationPreviewComponent {}
