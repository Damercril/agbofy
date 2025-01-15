import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ChooseDeliveryManComponent } from './choose-delivery-man.component';

describe('ChooseDeliveryManComponent', () => {
  let component: ChooseDeliveryManComponent;
  let fixture: ComponentFixture<ChooseDeliveryManComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [ChooseDeliveryManComponent]
});
    fixture = TestBed.createComponent(ChooseDeliveryManComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
