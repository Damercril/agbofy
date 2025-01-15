import { ComponentFixture, TestBed } from '@angular/core/testing';

import { DescriptionStepsComponent } from './description-steps.component';

describe('DescriptionStepsComponent', () => {
  let component: DescriptionStepsComponent;
  let fixture: ComponentFixture<DescriptionStepsComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [DescriptionStepsComponent]
});
    fixture = TestBed.createComponent(DescriptionStepsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
