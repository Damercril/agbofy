import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ProductImageStepsComponent } from './product-image-steps.component';

describe('ProductImageStepsComponent', () => {
  let component: ProductImageStepsComponent;
  let fixture: ComponentFixture<ProductImageStepsComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [ProductImageStepsComponent]
});
    fixture = TestBed.createComponent(ProductImageStepsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
