import { ComponentFixture, TestBed } from '@angular/core/testing';

import { SimpleTopNavigationComponent } from './simple-top-navigation.component';

describe('SimpleTopNavigationComponent', () => {
  let component: SimpleTopNavigationComponent;
  let fixture: ComponentFixture<SimpleTopNavigationComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [SimpleTopNavigationComponent]
});
    fixture = TestBed.createComponent(SimpleTopNavigationComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
