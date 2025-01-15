import {
  Component,
  EventEmitter,
  Input,
  OnChanges,
  Output,
  SimpleChanges,
} from '@angular/core';
import { ICategory } from 'src/app/interfaces/icategory';
import { CategorieService } from 'src/app/services/categorie.service';
import { NgClass, NgFor, NgIf } from '@angular/common';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-top-navigation',
  templateUrl: './top-navigation.component.html',
  styleUrls: ['./top-navigation.component.scss'],
  standalone: true,
  imports: [
    NzButtonModule,
    NzWaveModule,
    NzIconModule,
    NgClass,
    NgFor,
    NgIf,
    FormsModule,
  ],
})
export class TopNavigationComponent implements OnChanges {
  @Input('activeMode') activeMode: string = 'LIST';
  @Input('showDeviceButton') showDeviceButton: boolean = false;
  @Output('toggleView') toggleView: EventEmitter<string> = new EventEmitter();
  @Output('toggleEmulator') toggleEmulator: EventEmitter<boolean> =
    new EventEmitter();
  @Output('onNavigateCreate') onNavigateCreate: EventEmitter<any> =
    new EventEmitter();
  @Output('onFilterByCategories') onFilterByCategories: EventEmitter<string> =
    new EventEmitter();
  @Output('onSearch') onSearch: EventEmitter<string> = new EventEmitter();

  @Input('currentCategory') currentCategory: string = '';
  search: string = '';
  categories: ICategory[] = [];
  visibleDevice: boolean = false;

  onToggleViewMode(mode: string) {
    this.toggleView.emit(mode);
  }

  showDevice() {
    this.visibleDevice = !this.visibleDevice;
    this.toggleEmulator.emit(this.visibleDevice);
  }

  constructor(private _service: CategorieService) {
    this.getLastCategories();
  }

  ngOnChanges(changes: SimpleChanges): void {
    console.log(changes);
  }

  goCreate() {
    this.onNavigateCreate.emit(true);
  }

  getLastCategories() {
    this._service.getAll().subscribe((response) => {
      this.categories = response.data.items.slice(0, 3);
    });
  }

  filterByCategory(item: any) {
    this.onFilterByCategories.emit(item.id);
  }

  changeSearch(event: any) {
    this.search = event;
    this.onSearch.emit(this.search);
  }
}
