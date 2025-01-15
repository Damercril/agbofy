import { ComponentFixture, TestBed } from '@angular/core/testing';

import { AddImgStepsComponent } from './add-img-steps.component';

describe('AddImgStepsComponent', () => {
  let component: AddImgStepsComponent;
  let fixture: ComponentFixture<AddImgStepsComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [AddImgStepsComponent]
});
    fixture = TestBed.createComponent(AddImgStepsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
