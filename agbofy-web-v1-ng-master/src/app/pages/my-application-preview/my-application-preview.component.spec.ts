import { ComponentFixture, TestBed } from '@angular/core/testing';

import { MyApplicationPreviewComponent } from './my-application-preview.component';

describe('MyApplicationPreviewComponent', () => {
  let component: MyApplicationPreviewComponent;
  let fixture: ComponentFixture<MyApplicationPreviewComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [MyApplicationPreviewComponent]
});
    fixture = TestBed.createComponent(MyApplicationPreviewComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
