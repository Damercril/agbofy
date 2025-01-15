import { ComponentFixture, TestBed } from '@angular/core/testing';

import { TopNavigationUIComponent } from './top-navigation-ui.component';

describe('TopNavigationUIComponent', () => {
  let component: TopNavigationUIComponent;
  let fixture: ComponentFixture<TopNavigationUIComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [TopNavigationUIComponent]
});
    fixture = TestBed.createComponent(TopNavigationUIComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
