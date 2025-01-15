import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { deliveryManDetailsResolver } from './delivery-man-details.resolver';

describe('deliveryManDetailsResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => deliveryManDetailsResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
