import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { catalogListResolver } from './catalog-list.resolver';

describe('catalogListResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => catalogListResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
