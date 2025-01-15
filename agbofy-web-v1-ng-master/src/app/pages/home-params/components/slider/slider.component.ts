import { Component, Input, OnInit } from '@angular/core';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NgIf, NgFor, NgClass } from '@angular/common';
// import { OwlOptions } from "ngx-owl-carousel-o";

interface carouselImages {

  imagesSrc:string;
 
}

@Component({
    selector: 'app-slider',
    templateUrl: './slider.component.html',
    styleUrls: ['./slider.component.scss'],
    standalone: true,
    imports: [NgIf, NgFor, NgClass, NzIconModule, NzButtonModule]
})
export class SliderComponent implements OnInit{

  @Input() images: carouselImages[] = [];

  @Input() indicators = true;

  @Input() controls = true;

  selectedIndex = 0;

  selectImage(index:number){
    this.selectedIndex = index;
  }

  openPrevClick(){
    if(this.selectedIndex ===0){
      this.selectedIndex = this.images.length -1;
    } else{
      this.selectedIndex --;
    }
  }

  openNextClick(){
    if(this.selectedIndex === this.images.length -1){
      this.selectedIndex = 0;
    } else{
      this.selectedIndex ++;
    }
  }

  ngOnInit() {
    
  }


}
