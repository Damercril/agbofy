import { Component, OnInit } from '@angular/core';
import { Router } from '@angular/router';
import { Chart, Colors, registerables } from 'node_modules/chart.js';
import { IStatistique } from 'src/app/interfaces/istatistique';
import { ShopAccountService } from 'src/app/services/shop-account.service';
import * as moment from 'moment';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { CommonModule } from '@angular/common';
Chart.register(...registerables);
Chart.register(Colors);

@Component({
  selector: 'app-dashboard-home',
  templateUrl: './dashboard-home.component.html',
  styleUrls: ['./dashboard-home.component.scss'],
  standalone: true,
  imports: [NzGridModule, CommonModule],
})
export class DashboardHomeComponent implements OnInit {
  labelDataProperty: any[] = [];
  realleDataProperty: any[] = [];
  colorsDataProperty: any[] = [];
  labelData: any;
  realData: any;
  colorData: any;
  stats!: IStatistique;

  constructor(private _router: Router, private _service: ShopAccountService) {
    this._service.stats$.subscribe((response) => {
      this.stats = response;
      console.log(response);
    });
  }

  ngOnInit() {
    this.renderLineChart();
    this.renderPieChart();
    this.renderDeliverymanChart();
  }

  renderDeliverymanChart() {
    const labels = this.stats.deliveryMenGroupingByDate.map((item) =>
      moment(item.date).format('DD/MM/YYYY')
    );
    const data = this.stats.deliveryMenGroupingByDate.map((item) => item.count);

    const myChart = new Chart('deliveryBarChart', {
      type: 'bar',
      data: {
        labels: labels,
        datasets: [
          {
            label: 'Statistique enregistrement des livreurs',
            backgroundColor: [' rgba(255, 124, 65, 1)'],
            data: data,
          },
        ],
      },

      options: {
        scales: {
          y: {
            beginAtZero: true,
            display: false,
          },
        },
      },
    });
  }

  renderLineChart() {
    let labels = [];

    if (
      this.stats.articlesGroupingByDate.length >
      this.stats.orderGroupingByDate.length
    ) {
      labels = this.stats.articlesGroupingByDate.map((item) =>
        moment(item.date).format('DD/MM/YYYY')
      );
    } else {
      labels = this.stats.orderGroupingByDate.map((item) =>
        moment(item.date).format('DD/MM/YYYY')
      );
    }

    const data = this.stats.orderGroupingByDate.map((item) => item.count);
    const dataArticles = this.stats.articlesGroupingByDate.map(
      (item) => item.count
    );

    const dataCategories = this.stats.categoriesGroupingByDate.map(
      (item) => item.count
    );

    new Chart('linechart', {
      type: 'line',

      data: {
        labels: labels,
        datasets: [
          {
            label: 'Commandes',
            data: data,
            borderWidth: 2,
            borderColor: 'rgba(255, 124, 65, 1)',
          },
          {
            label: 'Articles',
            data: dataArticles,
            borderWidth: 2,
            borderColor: '#fbbc05',
          },
          {
            label: 'Catégories',
            data: dataCategories,
            borderWidth: 2,
            borderColor: '#34b76e',
          },
        ],
      },

      options: {
        responsive: true,

        scales: {
          y: {
            beginAtZero: true,
            display: true,
          },
        },
        elements: {
          line: {
            tension: 0.4,
          },
        },
      },
    });
  }

  renderPieChart() {
    const data = {
      labels: ['Commandes en cours', 'Commandes livrées', 'Commandes annulés'],
      datasets: [
        {
          data: [
            this.stats.totalDeliveriesInProgress,
            this.stats.totalDeliveredOrders,
            this.stats.totalCanceledOrders,
          ],
          backgroundColor: ['#ff7c41', '#34b76e', '#fbbc05'],
          borderWidth: 2,
        },
      ],
    };

    new Chart('piechart', {
      type: 'pie',
      data: data,
      options: {
        responsive: true,
        plugins: {
          legend: {
            position: 'top',

            rtl: false,
            labels: {
              textAlign: 'center',
            },
          },
        },
      },
    });
  }
}
