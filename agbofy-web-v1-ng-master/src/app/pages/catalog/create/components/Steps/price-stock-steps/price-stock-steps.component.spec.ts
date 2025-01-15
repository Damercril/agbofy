import { ComponentFixture, TestBed } from '@angular/core/testing';

import { PriceStockStepsComponent } from './price-stock-steps.component';

describe('PriceStockStepsComponent', () => {
  let component: PriceStockStepsComponent;
  let fixture: ComponentFixture<PriceStockStepsComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [PriceStockStepsComponent]
});
    fixture = TestBed.createComponent(PriceStockStepsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
