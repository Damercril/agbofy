import { TestBed } from '@angular/core/testing';

import { MerchantShopService } from './merchant-shop.service';

describe('MerchantShopService', () => {
  let service: MerchantShopService;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    service = TestBed.inject(MerchantShopService);
  });

  it('should be created', () => {
    expect(service).toBeTruthy();
  });
});
