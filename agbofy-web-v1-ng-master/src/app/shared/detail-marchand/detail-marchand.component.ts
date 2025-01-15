import { Component } from '@angular/core';
import { NzTagModule } from 'ng-zorro-antd/tag';
import { NgFor, NgIf } from '@angular/common';
import { NzTableModule } from 'ng-zorro-antd/table';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
    selector: 'app-detail-marchand',
    templateUrl: './detail-marchand.component.html',
    styleUrls: ['./detail-marchand.component.scss'],
    standalone: true,
    imports: [NzButtonModule, NzWaveModule, NzTableModule, NgFor, NgIf, NzTagModule]
})
export class DetailMarchandComponent {
  listOfData = [
    {
      key: '1',
      client: 'Super User',
      contact: '057102770',
      adresse: 'EMPT , Rue Adjé Péssi, Bingerville , Abidjan......',
      date: '5 novembre 2023 22:45',
      address: 'New York',
      statut: 'Remis au client',
      livreur: 'Jhon Moussavo',
      type: 'orange',
    },
    {
      key: '2',
      client: ' User',
      contact: '057102770',
      adresse: 'EMPT , Rue Adjé Péssi, Bingerville , Abidjan......',
      date: '5 novembre 2023 22:45',
      address: 'New York',
      statut: 'Remis au client',
      livreur: 'Jhon Moussavo',
      type: 'violet',
    },
    {
      key: '3',
      client: 'Super User',
      contact: '057102770',
      adresse: 'EMPT , Rue Adjé Péssi, Bingerville , Abidjan......',
      date: '5 novembre 2023 22:45',
      address: 'New York',
      statut: 'Remis au client',
      livreur: 'Jhon Moussavo',
      type: 'jaune',
    },
    {
      key: '4',
      client: ' User',
      contact: '057102770',
      adresse: 'EMPT , Rue Adjé Péssi, Bingerville , Abidjan......',
      date: '5 novembre 2023 22:45',
      address: 'New York',
      statut: 'Remis au client',
      livreur: 'Jhon Moussavo',
      type: 'orange',
    },
  ];
}
