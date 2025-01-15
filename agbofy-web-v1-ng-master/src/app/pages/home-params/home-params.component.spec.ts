import { ComponentFixture, TestBed } from '@angular/core/testing';

import { HomeParamsComponent } from './home-params.component';

describe('HomeParamsComponent', () => {
  let component: HomeParamsComponent;
  let fixture: ComponentFixture<HomeParamsComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [HomeParamsComponent]
});
    fixture = TestBed.createComponent(HomeParamsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
