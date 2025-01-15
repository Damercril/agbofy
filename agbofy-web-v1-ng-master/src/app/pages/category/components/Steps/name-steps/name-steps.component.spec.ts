import { ComponentFixture, TestBed } from '@angular/core/testing';

import { NameStepsComponent } from './name-steps.component';

describe('NameStepsComponent', () => {
  let component: NameStepsComponent;
  let fixture: ComponentFixture<NameStepsComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [NameStepsComponent]
});
    fixture = TestBed.createComponent(NameStepsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
