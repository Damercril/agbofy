import { ComponentFixture, TestBed } from '@angular/core/testing';

import { SpecificityStepsComponent } from './specificity-steps.component';

describe('SpecificityStepsComponent', () => {
  let component: SpecificityStepsComponent;
  let fixture: ComponentFixture<SpecificityStepsComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [SpecificityStepsComponent]
});
    fixture = TestBed.createComponent(SpecificityStepsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
