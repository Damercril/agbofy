import { Component, EventEmitter, Input, Output } from '@angular/core';
import { ICategory } from 'src/app/interfaces/icategory';
import { NgIf, NgStyle } from '@angular/common';

@Component({
    selector: 'app-categorie-item',
    templateUrl: './categorie-item.component.html',
    styleUrls: ['./categorie-item.component.scss'],
    standalone: true,
    imports: [NgIf, NgStyle],
})
export class CategorieItemComponent {
  @Output('goDetailsPage') goDetailsPage: EventEmitter<any> =
    new EventEmitter();
  pictureUrl: string =
    'https://ui-avatars.com/api/?background=ff7c41&color=fff&bold=true&name=';

  @Input('categorieData') categorieData!: ICategory;

  goDetails() {
    this.goDetailsPage.emit({
      id: this.categorieData.id,
    });
  }
}
