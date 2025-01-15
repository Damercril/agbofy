import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ListDeliveryDriversComponent } from './list-delivery-drivers.component';

describe('ListDeliveryDriversComponent', () => {
  let component: ListDeliveryDriversComponent;
  let fixture: ComponentFixture<ListDeliveryDriversComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
      imports: [ListDeliveryDriversComponent],
    });
    fixture = TestBed.createComponent(ListDeliveryDriversComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
