import { ComponentFixture, TestBed } from '@angular/core/testing';

import { OrderArticleItemComponent } from './order-article-item.component';

describe('OrderArticleItemComponent', () => {
  let component: OrderArticleItemComponent;
  let fixture: ComponentFixture<OrderArticleItemComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [OrderArticleItemComponent]
});
    fixture = TestBed.createComponent(OrderArticleItemComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
