import { ComponentFixture, TestBed } from '@angular/core/testing';
import { DetailsCategorieComponent } from './details-categorie.component';

describe('DetailsCatComponent', () => {
  let component: DetailsCategorieComponent;
  let fixture: ComponentFixture<DetailsCategorieComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [DetailsCategorieComponent],
});
    fixture = TestBed.createComponent(DetailsCategorieComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
