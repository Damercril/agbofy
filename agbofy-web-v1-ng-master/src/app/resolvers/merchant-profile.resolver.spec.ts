import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { merchantProfileResolver } from './merchant-profile.resolver';

describe('merchantProfileResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => merchantProfileResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
