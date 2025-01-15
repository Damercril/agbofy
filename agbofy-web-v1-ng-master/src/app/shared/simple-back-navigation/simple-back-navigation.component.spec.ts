import { ComponentFixture, TestBed } from '@angular/core/testing';

import { SimpleBackNavigationComponent } from './simple-back-navigation.component';

describe('SimpleBackNavigationComponent', () => {
  let component: SimpleBackNavigationComponent;
  let fixture: ComponentFixture<SimpleBackNavigationComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [SimpleBackNavigationComponent]
});
    fixture = TestBed.createComponent(SimpleBackNavigationComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
