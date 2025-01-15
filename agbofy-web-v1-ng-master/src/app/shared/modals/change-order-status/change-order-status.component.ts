import { Component, OnInit } from '@angular/core';
import { FormGroup, FormBuilder, FormControl, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { NzModalRef } from 'ng-zorro-antd/modal';
import { IDropdown } from 'src/app/interfaces/idropdown';
import { DeliveryManService } from 'src/app/services/delivery-man.service';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzDatePickerModule } from 'ng-zorro-antd/date-picker';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NgIf, NgFor, CurrencyPipe } from '@angular/common';
import { NzGridModule } from 'ng-zorro-antd/grid';

@Component({
    selector: 'app-change-order-status',
    templateUrl: './change-order-status.component.html',
    styleUrls: ['./change-order-status.component.scss'],
    standalone: true,
    imports: [
        FormsModule,
        ReactiveFormsModule,
        NzGridModule,
        NgIf,
        NzFormModule,
        NzButtonModule,
        NzInputModule,
        NzSelectModule,
        NgFor,
        NzDatePickerModule,
        NzWaveModule,
        CurrencyPipe,
    ],
})
export class ChangeOrderStatusComponent implements OnInit {
  form: FormGroup;
  isLoading: boolean = false;
  haveAccepted: boolean | null = null;

  DEFAULT_PRICE = ['1000', '5000', '30000', '100000'];
  displayError: boolean = false;
  errorMessage: string = '';
  formattedDate: string = '';

  constructor(
    private _fb: FormBuilder,
    private modalRef: NzModalRef,
    private _deliveryManService: DeliveryManService
  ) {
    this.form = this._fb.group({
      status: new FormControl('', [Validators.required]),
      amount: new FormControl('', []),
      reason: new FormControl('', []),
      deliveryDate: new FormControl('', []),
    });
  }
  ngOnInit(): void {
    this.form.valueChanges.subscribe((value) => {
      if (value.status === 'ACCEPTED') {
        this.haveAccepted = true;
      } else {
        this.haveAccepted = false;
      }
    });
  }

  onCancel() {
    this.modalRef.close();
  }
  onSubmit() {
    const formRaw = this.form.getRawValue();

    if (formRaw.status !== 'ACCEPTED' && formRaw.status !== 'CANCEL') {
      this.displayError = true;
      this.isLoading = false;
      this.errorMessage = 'Vous devez choisir un statut pour votre commande';
      return;
    }

    if (formRaw.status === 'ACCEPTED' && !formRaw.amount) {
      this.displayError = true;
      this.isLoading = false;
      this.errorMessage = 'Le montant est requis';
      return;
    }
    if (formRaw.status === 'ACCEPTED' && !formRaw.deliveryDate) {
      this.displayError = true;
      this.isLoading = false;
      this.errorMessage = 'La date de livraison est requise !';
      return;
    }

    if (formRaw.status === 'CANCEL' && !formRaw.reason) {
      this.displayError = true;
      this.isLoading = false;
      this.errorMessage = "La raison d'annulation est requise";
      return;
    }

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

  setDefaultPrice(price: string) {
    this.form.get('amount')?.patchValue(price);
  }
}
