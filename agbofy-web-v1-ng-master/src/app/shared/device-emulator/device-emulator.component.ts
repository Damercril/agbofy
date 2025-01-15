import { Component, Input } from '@angular/core';
import { SafePipe } from '../../pipes/safe.pipe';

@Component({
  selector: 'app-device-emulator',
  templateUrl: './device-emulator.component.html',
  styleUrls: ['./device-emulator.component.scss'],
  standalone: true,
  imports: [SafePipe],
})
export class DeviceEmulatorComponent {
  @Input('url') url: string = 'https://agboshop.poc-demo.com';
}
