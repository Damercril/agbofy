import { ComponentFixture, TestBed } from '@angular/core/testing';

import { AdminAccountLayoutComponent } from './admin-account-layout.component';

describe('AdminAccountLayoutComponent', () => {
  let component: AdminAccountLayoutComponent;
  let fixture: ComponentFixture<AdminAccountLayoutComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [AdminAccountLayoutComponent]
});
    fixture = TestBed.createComponent(AdminAccountLayoutComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
