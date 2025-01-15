import { Injectable } from '@angular/core';
import { Observable, interval } from 'rxjs';
import { map } from 'rxjs/operators';

@Injectable({
  providedIn: 'root',
})
export class CurrentDatetimeService {
  currentDatetime$: Observable<Date>;

  constructor() {
    // Mettez à jour la date toutes les secondes (ajustez selon vos besoins)
    this.currentDatetime$ = interval(1000).pipe(map(() => new Date()));
  }
}
