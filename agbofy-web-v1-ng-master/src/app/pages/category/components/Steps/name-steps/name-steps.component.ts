import { Component, EventEmitter, Input, OnInit, Output } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';

@Component({
    selector: 'app-name-steps',
    templateUrl: './name-steps.component.html',
    styleUrls: ['./name-steps.component.scss'],
    standalone: true,
    imports: [FormsModule, ReactiveFormsModule, NzInputModule, NzButtonModule, NzWaveModule, NzIconModule]
})
export class NameStepsComponent implements OnInit {
  @Output('onGoNext') onGoNext = new EventEmitter<any>();
  @Input('name') name: string = '';
  form!: FormGroup;
  constructor(private _fb: FormBuilder) {}
  ngOnInit(): void {
    console.log(this.name);
    this.form = this._fb.group({
      name: new FormControl(this.name, [Validators.required]),
    });
  }

  goNextStep() {
    this.onGoNext.emit({
      formData: this.form.getRawValue().name,
      formKey: 0,
    });
  }
}

