import { ComponentFixture, TestBed } from '@angular/core/testing';

import { DeliveryManCardComponent } from './delivery-man-card.component';

describe('DeliveryManCardComponent', () => {
  let component: DeliveryManCardComponent;
  let fixture: ComponentFixture<DeliveryManCardComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [DeliveryManCardComponent]
});
    fixture = TestBed.createComponent(DeliveryManCardComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
