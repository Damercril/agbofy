import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { orderListResolver } from './order-list.resolver';

describe('orderListResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => orderListResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
