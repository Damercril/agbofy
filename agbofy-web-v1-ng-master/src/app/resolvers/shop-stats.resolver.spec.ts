import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { shopStatsResolver } from './shop-stats.resolver';

describe('shopStatsResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => shopStatsResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
