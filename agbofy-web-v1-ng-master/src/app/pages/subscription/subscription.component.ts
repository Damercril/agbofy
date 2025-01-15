import {Component} from '@angular/core';
import {IFeature, IOffer} from 'src/app/interfaces/ISubscriptionPlan';
import {SubscriptionPlanService} from 'src/app/services/subscription-plan.service';
import {API_RESPONSE_STATUS} from 'src/app/utils/enum';
import {NzIconModule} from 'ng-zorro-antd/icon';
import {NgFor, NgIf, CurrencyPipe} from '@angular/common';
import {NzNotificationService} from 'ng-zorro-antd/notification';
import {NzButtonModule} from 'ng-zorro-antd/button';
import {Router} from '@angular/router';
import {routeMap} from 'src/app/utils/routeMap';

declare let CinetPay: any; //declare CinetPay
@Component({
  selector: 'app-subscription',
  templateUrl: './subscription.component.html',
  styleUrls: ['./subscription.component.scss'],
  standalone: true,
  imports: [NgFor, NgIf, NzIconModule, CurrencyPipe, NzButtonModule],
})
export class SubscriptionComponent {
  offerts: IOffer[] = [];
  features: IFeature[] = [];
  EMPTY = [
    'Gestion de plusieurs boutiques',
    'Gestion des commandes',
    "Personnaliser l'application mobile",
    'Gestion des zones de livraison',
    "Compiler l'application mobile",
    'Gestion des catégories',
    'Gestion des catégories',
    'Gestion de plusieurs livreurs',
    'Déployer un nouveau nom de domaine',
    "Gestion des horaires d'ouverture",
  ];

  loading: boolean = false;

  constructor(
    private _service: SubscriptionPlanService,
    private _notifService: NzNotificationService,
    private _router: Router
  ) {
    this.getAll();
  }

  getAll() {
    this._service.loadSubscriptionPlan().subscribe((response) => {
      if (
        response.statusCode === API_RESPONSE_STATUS.SUCCESS ||
        response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000
      ) {
        this.offerts = response.data.offers;
        this.features = response.data.features;
      }
    });
  }

  /**
   * {
   *  "statusCode": 2020,
   *  "statusMessage": "Paiement initialisé.",
   *  "data": {
   *    "notify_url": "https://agbofy-api.poc-demo.com//callback/payment-notify",
   *    "transaction_id": "2be377f9-f870-4cff-a550-595def1e1267",
   *    "site_id": " ",
   *    "currency": "XOF",
   *    "apikey": "",
   *    "amount": 200
   *  }
   * }
   * @param id
   */
  public initSubcription(item: IOffer) {
    let id = item.id;
    this.loading = true;
    this._service.initSubscription(id).subscribe((response) => {
      this.loading = false;
      if (response.statusCode === 2020) {

        const NOTIFICATION_LINK = response.data.notify_url;
        console.log(NOTIFICATION_LINK);
        const API_KEY = response.data.apikey;
        const SITE_ID = response.data.site_id;
        const TRANSACTION_ID = response.data.transaction_id;
        const AMOUNT = response.data.amount;
        const CURRENCY = response.data.currency;


        CinetPay.setConfig({
          apikey: API_KEY,
          site_id: SITE_ID,
          mode: 'PRODUCTION',
          notify_url: NOTIFICATION_LINK
        });

        CinetPay.getCheckout({
          transaction_id: TRANSACTION_ID,
          amount: 100,
          currency: CURRENCY,
          channels: 'ALL',
          description: item.name.fr,
          //Fournir ces variables obligatoirement pour le paiements par carte bancaire
          // customer_name: "Joe",//Le nom du client
          // customer_surname: "Down",//Le prenom du client
          // customer_email: "down@test.com",//l'email du client
          // customer_phone_number: "088767611",//l'email du client
          // customer_address: "BP 0024",//addresse du client
          // customer_city: "Antananarivo",// La ville du client
          // customer_country: "CM",// le code ISO du pays
          // customer_state: "CM",// le code ISO l'état
          // customer_zip_code: "06510", // code postal
        });
        let _this = this;
        CinetPay.waitResponse(function (data: any) {
          // En cas d'échec
          if (data.status == "REFUSED") {
            _this._notifService.success(
              'Succès',
              "Votre paiement a échoué"
            ).onClick.subscribe(() => {
              window.location.reload();
            })

            window.location.reload();

          }
          // En cas de succès
          else if (data.status == "ACCEPTED") {
            _this._notifService.success(
              'Succès',
              'Votre paiement a été effectué avec succès'
            ).onClick.subscribe(() => {
              window.location.reload();
            })

            // correct, on delivre le service
            window.location.reload();

          }
        });

        return;
      }

      if (
        response.statusCode === API_RESPONSE_STATUS.SUCCESS ||
        response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000
      ) {
        this._router.navigate([routeMap.dashboard]).then(() => {
          this._notifService.success(
            'Succès',
            'Votre souscription a été éffectuée avec succès'
          );

          window.location.reload();
        });
      }
    });
  }
}
