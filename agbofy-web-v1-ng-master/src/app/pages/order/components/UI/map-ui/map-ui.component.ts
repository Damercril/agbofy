import { Component } from '@angular/core';
import * as L from 'leaflet';

import 'leaflet-fullscreen/dist/Leaflet.fullscreen.js';

@Component({
    selector: 'app-map-ui',
    templateUrl: './map-ui.component.html',
    styleUrls: ['./map-ui.component.scss'],
    standalone: true,
})
export class MapUIComponent {
  private map: any;

  ngAfterViewInit(): void {
    this.initMap();
  }

  private initMap(): void {
    this.map = L.map('map', {
      center: [5.3740998, -4.0075278],
      zoom: 13,
    });
    const tiles = L.tileLayer(
      'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png',
      {
        maxZoom: 18,
        minZoom: 3,
        attribution:
          '&copy; <a href="http://www.openstreetmap.org/copyright">OpenStreetMap</a>',
      }
    );
    tiles.addTo(this.map);

    (L.control as any)
      .fullscreen({
        position: 'topright',
        title: {
          false: 'Plein écran',
          true: 'Quitter plein écran',
        },
      })
      .addTo(this.map);

    this.map.pm.addControls({
      position: 'topleft',
      drawCircleMarker: false,
      drawCircle: false,
      drawRectangle: false,
      drawText: false,
      drawPolyline: false,
      drawMarker: false,
    });

    // Ajoutez les carrés rouges et bleus à des positions spécifiques
    this.addSquare(this.map, [0, 0], 'red-square');
    this.addSquare(this.map, [10, 10], 'blue-square');
  }

  private addSquare(
    map: L.Map,
    coordinates: [number, number],
    className: string
  ): void {
    const square = L.divIcon({
      className: className,
      iconSize: [20, 20],
    });

    L.marker(coordinates, { icon: square }).addTo(map);
  }
}
