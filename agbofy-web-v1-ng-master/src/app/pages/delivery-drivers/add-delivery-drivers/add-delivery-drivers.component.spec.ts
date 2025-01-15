import { ComponentFixture, TestBed } from '@angular/core/testing';

import { AddDeliveryDriversComponent } from './add-delivery-drivers.component';

describe('AddDeliveryComponentDrivers', () => {
  let component: AddDeliveryDriversComponent;
  let fixture: ComponentFixture<AddDeliveryDriversComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
      imports: [AddDeliveryDriversComponent],
    });
    fixture = TestBed.createComponent(AddDeliveryDriversComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
