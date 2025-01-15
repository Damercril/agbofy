import { Pipe, PipeTransform } from '@angular/core';
import { NOTIFICATION_EVENTS } from '../utils/constantes';

@Pipe({
  name: 'notificationEvent',
  standalone: true,
})
export class NotificationEventPipe implements PipeTransform {
  transform(value: string): string {
    const result = NOTIFICATION_EVENTS.find(
      (notification) => notification.value === value
    );
    return result?.label || '';
  }
}
