import { TestBed } from '@angular/core/testing';
import { ResolveFn } from '@angular/router';

import { notificationListResolver } from './notification-list.resolver';

describe('notificationListResolver', () => {
  const executeResolver: ResolveFn<boolean> = (...resolverParameters) => 
      TestBed.runInInjectionContext(() => notificationListResolver(...resolverParameters));

  beforeEach(() => {
    TestBed.configureTestingModule({});
  });

  it('should be created', () => {
    expect(executeResolver).toBeTruthy();
  });
});
