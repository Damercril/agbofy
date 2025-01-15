import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { categorieDetailsResolver } from './categorie-details.resolver';

describe('categorieDetailsResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => categorieDetailsResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
