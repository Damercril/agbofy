import { Component } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { NzModalRef } from 'ng-zorro-antd/modal';
import { IDeliveryMan } from 'src/app/interfaces/idelivery-man';
import { IDropdown } from 'src/app/interfaces/idropdown';
import { DeliveryManService } from 'src/app/services/delivery-man.service';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzDatePickerModule } from 'ng-zorro-antd/date-picker';
import { NgFor } from '@angular/common';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';

@Component({
    selector: 'app-choose-delivery-man',
    templateUrl: './choose-delivery-man.component.html',
    styleUrls: ['./choose-delivery-man.component.scss'],
    standalone: true,
    imports: [
        FormsModule,
        ReactiveFormsModule,
        NzGridModule,
        NzFormModule,
        NzButtonModule,
        NzInputModule,
        NzSelectModule,
        NgFor,
        NzDatePickerModule,
        NzWaveModule,
    ],
})
export class ChooseDeliveryManComponent {
  form: FormGroup;
  isLoading: boolean = false;
  deliveryMans: IDropdown[] = [];
  formattedDate: string = '';

  constructor(
    private _fb: FormBuilder,
    private modalRef: NzModalRef,
    private _deliveryManService: DeliveryManService
  ) {
    this.getDeliveryMan();
    this.form = this._fb.group({
      deliveryManId: new FormControl('', [Validators.required]),
      deliveryDate: new FormControl('', []),
    });
  }

  getDeliveryMan() {
    this._deliveryManService.dropDown().subscribe((response) => {
      this.deliveryMans = response.data;
    });
  }

  onCancel() {
    this.modalRef.close();
  }
  onSubmit() {
    const formRaw = this.form.getRawValue();
    formRaw.deliveryDate = this.formattedDate;

    this.modalRef.close({
      confirmed: true,
      formData: formRaw,
    });
  }

  disabledDate = (current: Date): boolean => {
    // Obtenez la date actuelle
    const currentDate = new Date();

    // Réglez la date actuelle sur le début de la journée pour ignorer l'heure actuelle
    currentDate.setHours(0, 0, 0, 0);

    // Réglez la date sélectionnée sur le début de la journée pour ignorer l'heure actuelle
    current.setHours(0, 0, 0, 0);

    // Comparez les dates et retournez true si la date sélectionnée est antérieure à la date actuelle
    return current < currentDate;
  };

  onDateChange(selectedDate: Date): void {
    if (selectedDate) {
      // Formatage de la date en "dd/mm/yyyy"
      const day = selectedDate.getDate();
      const month = selectedDate.getMonth() + 1; // Les mois commencent à 0, donc ajoutez 1
      const year = selectedDate.getFullYear();

      this.formattedDate = `${year}-${this.formatNumber(
        month
      )}-${this.formatNumber(day)}`;
    }
  }

  // Fonction utilitaire pour formater un nombre sur deux chiffres (ajoute un zéro au besoin)
  private formatNumber(num: number): string {
    return num < 10 ? `0${num}` : `${num}`;
  }
}
