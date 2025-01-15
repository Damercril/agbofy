import { Component, EventEmitter, Input, Output } from '@angular/core';
import { NzTimePickerModule } from 'ng-zorro-antd/time-picker';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzToolTipModule } from 'ng-zorro-antd/tooltip';
import {
  FormBuilder,
  FormControl,
  FormGroup,
  FormsModule,
  ReactiveFormsModule,
  Validators,
} from '@angular/forms';
import { ShopAccountService } from 'src/app/services/shop-account.service';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';

@Component({
  selector: 'app-work-item',
  templateUrl: './work-item.component.html',
  styleUrls: ['./work-item.component.scss'],
  standalone: true,
  imports: [
    NzToolTipModule,
    NzButtonModule,
    NzIconModule,
    NzGridModule,
    ReactiveFormsModule,
    FormsModule,
    NzTimePickerModule,
  ],
})
export class WorkItemComponent {
  @Input('dayInfo') dayInfo!: {
    index: number;
    day: string;
    startHour: string | null;
    endHour: string | null;
  };
  startHour: string | null = null;
  endHour: string | null = null;
  isLoading: boolean = false;

  @Output('onConfirmDate') onConfirmDate: EventEmitter<any> =
    new EventEmitter();

  constructor(private _notificationService: NzNotificationService) {}

  onSubmit() {
    this.isLoading = true;
    if (!this.startHour || !this.endHour) {
      this.isLoading = false;
      this._notificationService.error(
        'Erreur',
        "Veuillez choisir l'heure d'ouverture et de fermeture pour cette date"
      );

      return;
    }

    const startHour = new Date(this.startHour).getHours();
    const startMinute = new Date(this.startHour).getMinutes();

    const endHour = new Date(this.endHour).getHours();
    const endMinute = new Date(this.endHour).getMinutes();

    const dataSend = {
      index: this.dayInfo.index,
      startHour,
      startMinute,
      endHour,
      endMinute,
    };

    this.onConfirmDate.emit(dataSend);
  }
}
