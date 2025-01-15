import { ComponentFixture, TestBed } from '@angular/core/testing';

import { DeliveryManOrdersFilterComponent } from './delivery-man-orders-filter.component';

describe('DeliveryManOrdersFilterComponent', () => {
  let component: DeliveryManOrdersFilterComponent;
  let fixture: ComponentFixture<DeliveryManOrdersFilterComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [DeliveryManOrdersFilterComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(DeliveryManOrdersFilterComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
