import { ComponentFixture, TestBed } from '@angular/core/testing';

import { PublishAppModalComponent } from './publish-app-modal.component';

describe('PublishAppModalComponent', () => {
  let component: PublishAppModalComponent;
  let fixture: ComponentFixture<PublishAppModalComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [PublishAppModalComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(PublishAppModalComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
