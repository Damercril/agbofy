import { Component, OnInit } from '@angular/core';
import { Router } from '@angular/router';
import { routeMap } from 'src/app/core/routeMap';

@Component({
  selector: 'app-haeder',
  templateUrl: './haeder.component.html',
  styleUrls: ['./haeder.component.less']
})
export class HaederComponent implements OnInit {

  ngOnInit(): void {
    
  }
  constructor( private router:Router){}

  goToTarif(){
    this.router.navigate([routeMap.tarificationRoute.tarificaton]);
  }
}
