import { TestBed } from '@angular/core/testing';

import { ShopAccountService } from './shop-account.service';

describe('ShopAccountService', () => {
  let service: ShopAccountService;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    service = TestBed.inject(ShopAccountService);
  });

  it('should be created', () => {
    expect(service).toBeTruthy();
  });
});
