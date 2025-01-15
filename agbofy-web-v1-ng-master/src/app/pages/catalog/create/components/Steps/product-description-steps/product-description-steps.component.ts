import { Component, EventEmitter, Input, OnInit, Output } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';

@Component({
    selector: 'app-product-description-steps',
    templateUrl: './product-description-steps.component.html',
    styleUrls: ['./product-description-steps.component.scss'],
    standalone: true,
    imports: [
        FormsModule,
        ReactiveFormsModule,
        NzGridModule,
        NzFormModule,
        NzInputModule,
        NzButtonModule,
        NzWaveModule,
        NzIconModule,
    ],
})
export class ProductDescriptionStepsComponent implements OnInit {
  @Output('onGoNext') onGoNext = new EventEmitter<any>();
  @Output('onGoPrevious') onGoPrevious = new EventEmitter<any>();
  @Input('description') description: string = '';
  form!: FormGroup;

  constructor(private _fb: FormBuilder) {}

  ngOnInit(): void {
    this.form = this._fb.group({
      description: new FormControl(this.description, [Validators.required]),
    });
  }

  goNextStep() {
    this.onGoNext.emit({
      formData: this.form.getRawValue().description,
      formKey: 1,
    });
  }
  goPrevious() {
    this.onGoPrevious.emit();
  }
}
