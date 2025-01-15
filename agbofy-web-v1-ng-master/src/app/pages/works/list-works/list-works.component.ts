import { Component } from '@angular/core';
import { WorkItemComponent } from '../components/work-item/work-item.component';
import { SimpleBackNavigationComponent } from '../../../shared/simple-back-navigation/simple-back-navigation.component';
import { FormBuilder } from '@angular/forms';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { ShopAccountService } from 'src/app/services/shop-account.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
  selector: 'app-list-works',
  templateUrl: './list-works.component.html',
  styleUrls: ['./list-works.component.scss'],
  standalone: true,
  imports: [SimpleBackNavigationComponent, WorkItemComponent, NzButtonModule],
})
export class ListWorksComponent {
  WEEKINFO: Array<{
    index: number;
    day: string;
    startHour: string | null;
    endHour: string | null;
    startMinute: string | null;
    endMinute: string | null;
  }> = [
    {
      index: 1,
      day: 'Lundi',
      startHour: null,
      endHour: null,
      startMinute: null,
      endMinute: null,
    },
    {
      index: 2,
      day: 'Mardi',
      startHour: null,
      endHour: null,
      startMinute: null,
      endMinute: null,
    },
    {
      index: 3,
      day: 'Mercredi',
      startHour: null,
      endHour: null,
      startMinute: null,
      endMinute: null,
    },
    {
      index: 4,
      day: 'Jeudi',
      startHour: null,
      endHour: null,
      startMinute: null,
      endMinute: null,
    },
    {
      index: 5,
      day: 'Vendredi',
      startHour: null,
      endHour: null,
      startMinute: null,
      endMinute: null,
    },
    {
      index: 6,
      day: 'Samedi',
      startHour: null,
      endHour: null,
      startMinute: null,
      endMinute: null,
    },
    {
      index: 7,
      day: 'Dimanche',
      startHour: null,
      endHour: null,
      startMinute: null,
      endMinute: null,
    },
  ];

  isLoading: boolean = false;
  shopId!: string;
  constructor(
    private fb: FormBuilder,
    private _service: ShopAccountService,
    private _notificationService: NzNotificationService,
    private _shopAccount: ShopAccountService
  ) {
    this._shopAccount.profile$.subscribe((response) => {
      this.shopId = response.id;
      if (response.hours) {
        this.fillHour(response.hours);
      }
    });
  }

  fillHour(hours: any) {
    hours.map((hour: any) => {
      const WEEK_DAY_INDEX = this.WEEKINFO.findIndex(
        (item) => item.index === hour.day
      );

      console.log(hour);

      // const openTime = hour.open.split(':');
      // const current_hour = parseInt(openTime[0], 10); // Convertir la partie heure en nombre
      // const minute = parseInt(openTime[1], 10); // Convertir la partie minute en nombre

      // const closeTime = hour.close.split(':');
      // const close_hour = parseInt(closeTime[0], 10); // Convertir la partie heure en nombre
      // const close_minute = parseInt(closeTime[1], 10); // Convertir la partie minute en nombre

      // this.WEEKINFO[WEEK_DAY_INDEX].startHour = current_hour.toString();
      // this.WEEKINFO[WEEK_DAY_INDEX].startMinute = minute.toString();

      // this.WEEKINFO[WEEK_DAY_INDEX].endHour = close_hour.toString();
      // this.WEEKINFO[WEEK_DAY_INDEX].startMinute = close_minute.toString();
    });
  }

  updateDayInfo(event: any) {
    const dayIndex = event.index;
    const selectedDayIndex = this.WEEKINFO.findIndex(
      (item) => item.index === dayIndex
    );
    this.WEEKINFO[selectedDayIndex].day = event.day;
    this.WEEKINFO[selectedDayIndex].startHour = event.startHour;
    this.WEEKINFO[selectedDayIndex].startMinute = event.startMinute;
    this.WEEKINFO[selectedDayIndex].endHour = event.endHour;
    this.WEEKINFO[selectedDayIndex].endMinute = event.endMinute;
  }

  onSubmit() {
    const allPropertiesValid = this.WEEKINFO.every(this.checkObjectProperties);

    if (allPropertiesValid) {
      console.log("Toutes les propriétés sont différentes de null ou ''.");
    } else {
      this._notificationService.error(
        'Erreur',
        "Veuillez remplir toutes les heures d'activité"
      );

      return;
    }
    const openHours: Array<any> = [];
    this.WEEKINFO.map((data, index) => {
      openHours.push({
        dayIndex: data.index,
        times: {
          startHour: data.startHour,
          startMinute: data.startMinute,
          endHour: data.endHour,
          endMinute: data.endMinute,
        },
      });
    });

    const dataSend = {
      openHours: openHours,
    };

    console.log(dataSend);

    this._service.updateHours(this.shopId, dataSend).subscribe({
      next: (response: any) => {
        this.isLoading = false;
        if (
          response.statusCode === API_RESPONSE_STATUS.SUCCESS ||
          response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000
        ) {
          this._notificationService.success(
            'Opération terminée',
            response.statusMessage
          );
          window.location.reload();
        } else {
          this._notificationService.error('Erreur', response.statusMessage);
        }
      },
      error: (error: any) => {
        this.isLoading = false;
        this._notificationService.error(
          'Erreur',
          'Une ereur est survenue lors de la connexion au serveur'
        );
      },
    });
  }

  checkObjectProperties(obj: any) {
    for (let key in obj) {
      if (obj.hasOwnProperty(key) && (obj[key] === null || obj[key] === '')) {
        return false;
      }
    }
    return true;
  }
}
