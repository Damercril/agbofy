import { ComponentFixture, TestBed } from '@angular/core/testing';

import { LocationUIComponent } from './location-ui.component';

describe('LocationUIComponent', () => {
  let component: LocationUIComponent;
  let fixture: ComponentFixture<LocationUIComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [LocationUIComponent]
});
    fixture = TestBed.createComponent(LocationUIComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
