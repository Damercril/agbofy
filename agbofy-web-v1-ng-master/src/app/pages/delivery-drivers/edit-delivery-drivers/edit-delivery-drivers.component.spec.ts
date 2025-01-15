import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EditDeliveryDriversComponent } from './edit-delivery-drivers.component';

describe('EditDeliveryDriversComponent', () => {
  let component: EditDeliveryDriversComponent;
  let fixture: ComponentFixture<EditDeliveryDriversComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
      imports: [EditDeliveryDriversComponent],
    });
    fixture = TestBed.createComponent(EditDeliveryDriversComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
