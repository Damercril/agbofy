import { ComponentFixture, TestBed } from '@angular/core/testing';

import { GridUIComponent } from './grid-ui.component';

describe('GridUIComponent', () => {
  let component: GridUIComponent;
  let fixture: ComponentFixture<GridUIComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [GridUIComponent]
});
    fixture = TestBed.createComponent(GridUIComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
