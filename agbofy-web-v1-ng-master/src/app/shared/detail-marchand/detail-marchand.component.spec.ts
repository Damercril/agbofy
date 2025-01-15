import { ComponentFixture, TestBed } from '@angular/core/testing';

import { DetailMarchandComponent } from './detail-marchand.component';

describe('DetailMarchandComponent', () => {
  let component: DetailMarchandComponent;
  let fixture: ComponentFixture<DetailMarchandComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [DetailMarchandComponent]
});
    fixture = TestBed.createComponent(DetailMarchandComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
