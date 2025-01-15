import { ComponentFixture, TestBed } from '@angular/core/testing';

import { DetailsDeliveryDriversComponent } from './details-delivery-drivers.component';

describe('DetailsDeliveryDriversComponent', () => {
  let component: DetailsDeliveryDriversComponent;
  let fixture: ComponentFixture<DetailsDeliveryDriversComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
      imports: [DetailsDeliveryDriversComponent],
    });
    fixture = TestBed.createComponent(DetailsDeliveryDriversComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
