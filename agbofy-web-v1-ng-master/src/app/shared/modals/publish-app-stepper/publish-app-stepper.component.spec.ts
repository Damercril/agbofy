import { ComponentFixture, TestBed } from '@angular/core/testing';

import { PublishAppStepperComponent } from './publish-app-stepper.component';

describe('PublishAppStepperComponent', () => {
  let component: PublishAppStepperComponent;
  let fixture: ComponentFixture<PublishAppStepperComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [PublishAppStepperComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(PublishAppStepperComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
