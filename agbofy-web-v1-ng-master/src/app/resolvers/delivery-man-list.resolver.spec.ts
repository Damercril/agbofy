import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { deliveryManListResolver } from './delivery-man-list.resolver';

describe('deliveryManListResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => deliveryManListResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
