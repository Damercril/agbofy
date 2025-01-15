import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { merchantShopsListResolver } from './merchant-shops-list.resolver';

describe('merchantShopsListResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => merchantShopsListResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
