import { Component, EventEmitter, Output } from '@angular/core';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
    selector: 'app-specificity-steps',
    templateUrl: './specificity-steps.component.html',
    styleUrls: ['./specificity-steps.component.scss'],
    standalone: true,
    imports: [
        NzButtonModule,
        NzIconModule,
        NzWaveModule,
    ],
})
export class SpecificityStepsComponent {
  @Output('onGoNext') onGoNext = new EventEmitter<any>();
  @Output('onGoPrevious') onGoPrevious = new EventEmitter<any>();

  goNextStep() {
    this.onGoNext.emit({
      formData: null,
      formKey: 3,
    });
  }
  goPrevious() {
    this.onGoPrevious.emit();
  }
}
