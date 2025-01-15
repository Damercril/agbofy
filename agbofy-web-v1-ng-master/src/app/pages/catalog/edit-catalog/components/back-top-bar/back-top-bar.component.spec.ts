import { ComponentFixture, TestBed } from '@angular/core/testing';

import { BackTopBarComponent } from './back-top-bar.component';

describe('BackTopBarComponent', () => {
  let component: BackTopBarComponent;
  let fixture: ComponentFixture<BackTopBarComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [BackTopBarComponent]
});
    fixture = TestBed.createComponent(BackTopBarComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
