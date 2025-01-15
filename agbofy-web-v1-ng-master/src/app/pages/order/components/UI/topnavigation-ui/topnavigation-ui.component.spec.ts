import { ComponentFixture, TestBed } from '@angular/core/testing';

import { TopnavigationUIComponent } from './topnavigation-ui.component';

describe('TopnavigationUIComponent', () => {
  let component: TopnavigationUIComponent;
  let fixture: ComponentFixture<TopnavigationUIComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [TopnavigationUIComponent]
});
    fixture = TestBed.createComponent(TopnavigationUIComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
