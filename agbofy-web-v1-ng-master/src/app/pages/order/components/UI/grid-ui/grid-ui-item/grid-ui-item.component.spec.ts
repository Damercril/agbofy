import { ComponentFixture, TestBed } from '@angular/core/testing';

import { GridUiItemComponent } from './grid-ui-item.component';

describe('GridUiItemComponent', () => {
  let component: GridUiItemComponent;
  let fixture: ComponentFixture<GridUiItemComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [GridUiItemComponent]
});
    fixture = TestBed.createComponent(GridUiItemComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
