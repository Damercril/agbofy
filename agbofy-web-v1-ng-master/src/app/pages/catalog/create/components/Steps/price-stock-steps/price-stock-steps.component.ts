import { Component, EventEmitter, Output } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';

@Component({
    selector: 'app-price-stock-steps',
    templateUrl: './price-stock-steps.component.html',
    styleUrls: ['./price-stock-steps.component.scss'],
    standalone: true,
    imports: [
        FormsModule,
        ReactiveFormsModule,
        NzInputModule,
        NzButtonModule,
        NzIconModule,
        NzSelectModule,
        NzWaveModule,
    ],
})
export class PriceStockStepsComponent {
  productPrice: number = 0;
  availableQuantity: number = 1;
  @Output('onGoNext') onGoNext = new EventEmitter<any>();
  @Output('onGoPrevious') onGoPrevious = new EventEmitter<any>();

  form: FormGroup;

  constructor(
    private _fb: FormBuilder,
    private _notificationService: NzNotificationService
  ) {
    this.form = this._fb.group({
      price: new FormControl('100', [Validators.required]),
    });
  }

  goNextStep() {
    if (isNaN(this.productPrice)) {
      this._notificationService.error(
        'Erreur',
        'Le prix du produit est invalide !'
      );

      return;
    }

    this.onGoNext.emit({
      formData: {
        price: this.form.getRawValue().price,
        quantity: this.availableQuantity,
      },
      formKey: 1,
    });
  }
  goPrevious() {
    this.onGoPrevious.emit();
  }

  changePrice(event: any) {
    console.log(event);
    this.productPrice = event;
  }

  manageAvailableQuantity(mode: string) {
    if (mode === 'increase') {
      this.availableQuantity += 1;
    } else {
      if (this.availableQuantity > 2) {
        this.availableQuantity -= 1;
      }
    }
  }
}
