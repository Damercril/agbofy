import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ShopAccountCreationModalComponent } from './shop-account-creation-modal.component';

describe('ShopAccountCreationModalComponent', () => {
  let component: ShopAccountCreationModalComponent;
  let fixture: ComponentFixture<ShopAccountCreationModalComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [ShopAccountCreationModalComponent]
});
    fixture = TestBed.createComponent(ShopAccountCreationModalComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
