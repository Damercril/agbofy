import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ProductDescriptionStepsComponent } from './product-description-steps.component';

describe('ProductDescriptionStepsComponent', () => {
  let component: ProductDescriptionStepsComponent;
  let fixture: ComponentFixture<ProductDescriptionStepsComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [ProductDescriptionStepsComponent]
});
    fixture = TestBed.createComponent(ProductDescriptionStepsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
