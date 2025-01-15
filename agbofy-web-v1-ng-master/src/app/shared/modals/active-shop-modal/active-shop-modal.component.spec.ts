import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ActiveShopModalComponent } from './active-shop-modal.component';

describe('ActiveShopModalComponent', () => {
  let component: ActiveShopModalComponent;
  let fixture: ComponentFixture<ActiveShopModalComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [ActiveShopModalComponent]
});
    fixture = TestBed.createComponent(ActiveShopModalComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
