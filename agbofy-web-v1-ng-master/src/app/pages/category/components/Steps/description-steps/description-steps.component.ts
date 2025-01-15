import { Component, EventEmitter, Input, OnInit, Output } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { NgIf } from '@angular/common';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';

@Component({
    selector: 'app-description-steps',
    templateUrl: './description-steps.component.html',
    styleUrls: ['./description-steps.component.scss'],
    standalone: true,
    imports: [
        FormsModule,
        ReactiveFormsModule,
        NzInputModule,
        NzButtonModule,
        NzWaveModule,
        NzIconModule,
        NgIf,
    ],
})
export class DescriptionStepsComponent implements OnInit {
  @Output('onGoNext') onGoNext = new EventEmitter<any>();
  @Output('onGoPrevious') onGoPrevious = new EventEmitter<any>();
  @Input('description') description: string = '';
  @Input('haveLoading') haveLoading: boolean = false;
  @Input('isFinalStep') isFinalStep: boolean = false;
  @Input('isLoading') isLoading: boolean = false;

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
