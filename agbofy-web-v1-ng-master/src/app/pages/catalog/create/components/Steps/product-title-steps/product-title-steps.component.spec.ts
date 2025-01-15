import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ProductTitleStepsComponent } from './product-title-steps.component';

describe('ProductTitleStepsComponent', () => {
  let component: ProductTitleStepsComponent;
  let fixture: ComponentFixture<ProductTitleStepsComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [ProductTitleStepsComponent]
});
    fixture = TestBed.createComponent(ProductTitleStepsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
