import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { categorieListResolver } from './categorie-list.resolver';

describe('categorieListResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => categorieListResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
