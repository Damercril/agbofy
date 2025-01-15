import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ShortCategorieFormModalComponent } from './short-categorie-form-modal.component';

describe('ShortCategorieFormModalComponent', () => {
  let component: ShortCategorieFormModalComponent;
  let fixture: ComponentFixture<ShortCategorieFormModalComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [ShortCategorieFormModalComponent]
});
    fixture = TestBed.createComponent(ShortCategorieFormModalComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
