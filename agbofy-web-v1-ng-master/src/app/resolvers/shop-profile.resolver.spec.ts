import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { shopProfileResolver } from './shop-profile.resolver';

describe('shopProfileResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => shopProfileResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
