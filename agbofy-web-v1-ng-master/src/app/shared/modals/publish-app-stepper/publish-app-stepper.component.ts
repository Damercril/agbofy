import { CommonModule } from '@angular/common';
import { Component, Input } from '@angular/core';

@Component({
  selector: 'app-publish-app-stepper',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './publish-app-stepper.component.html',
  styleUrl: './publish-app-stepper.component.scss',
})
export class PublishAppStepperComponent {
  @Input('step') step: number = 1;
}
