import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
    name: 'orderStatus',
    standalone: true,
})
export class OrderStatusPipe implements PipeTransform {
  mappingDatas = [
    {
      value: 'CREATED',
      label: 'Nouvelle commande',
      color: '#3498db', // Bleu
    },
    {
      value: 'ACCEPTED',
      label: 'Commande acceptée',
      color: '#2ecc71', // Vert
    },
    {
      value: 'PREPARED',
      label: 'Commande en cours de préparation',
      color: '#f39c12', // Orange
    },
    {
      value: 'PICKUP',
      label: 'Commande récupérée par le livreur',
      color: '#e74c3c', // Rouge
    },
    {
      value: 'ONGOING',
      label: 'Commande en cours de livraison',
      color: '#9b59b6', // Violet
    },
    {
      value: 'DELIVERED',
      label: 'Commande livrée',
      color: '#27ae60', // Émeraude
    },
    {
      value: 'CANCEL',
      label: 'Commande annulée',
      color: '#c0392b', // Marron
    },
  ];

  transform(value: string | null): {
    value: string;
    label: string;
    color: string;
  } {
    const element = this.mappingDatas.find((item) => item.value === value);

    return (
      element || {
        value: 'NEW',
        label: 'Nouvelle commande',
        color: '#34495e', // Gris
      }
    );
  }
}
