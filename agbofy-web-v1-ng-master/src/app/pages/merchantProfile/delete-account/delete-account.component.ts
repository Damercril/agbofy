import { NgFor } from '@angular/common';
import { Component } from '@angular/core';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';

@Component({
  selector: 'app-delete-account',
  standalone: true,
  imports: [NgFor, NzInputModule, NzButtonModule],
  templateUrl: './delete-account.component.html',
  styleUrl: './delete-account.component.scss',
})
export class DeleteAccountComponent {
  TEXTS = [
    'Je ne souhaite plus utiliser cette application pour des raisons personnelles',
    "J'ai trouvé une alternative qui correspond mieux à mes attentes",
    "Mes besoins d'achat en ligne ont diminué",
    "J'ai plusieurs comptes",
    'Probleme de sécurité ou de confidentialité',
    'une autre raison',
  ];

  RECOMMANDATION_TEXT =
    "Vos suggestions et commentaires nous sont prévieux et nous aideront à ameliorer notre service. Merci d'avance pour votre contribution";
  isLoading: boolean = false;

  onSubmit() {}
}
