import { Component } from '@angular/core';
import { FormBuilder } from '@angular/forms';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { ICategory } from 'src/app/interfaces/icategory';
import { CategorieService } from 'src/app/services/categorie.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { FileUploadButtonComponent } from '../../../shared/file-upload-button/file-upload-button.component';
import { NgStyle } from '@angular/common';

@Component({
  selector: 'app-details-categorie',
  templateUrl: './details-categorie.component.html',
  styleUrls: ['./details-categorie.component.scss'],
  standalone: true,
  imports: [NgStyle, FileUploadButtonComponent, NzButtonModule, NzWaveModule],
})
export class DetailsCategorieComponent {
  categorie!: ICategory;
  pictureUrl: string | any = 'assets/images/placeholder.png';
  isLoading: boolean = false;
  constructor(
    private _fb: FormBuilder,
    private _notificationService: NzNotificationService,
    private _service: CategorieService,
    private _router: Router
  ) {
    this._service.categorie$.subscribe((response) => {
      this.categorie = response;

      if (this.categorie.image) {
        this.pictureUrl = this.categorie.image;
      }
    });
  }

  goEdit() {
    this._router.navigate([routeMap.category.edit, this.categorie.id]);
  }

  onFileSelected(file: File) {
    const allowedTypes = ['image/jpeg', 'image/png', 'image/jpg'];
    // Return if the file is not allowed
    if (!allowedTypes.includes(file.type)) {
      const message =
        'Image non valide. Les extensions autorisées sont jpeg,png et le jpg';
      this._notificationService.error('Attentiton', message);
      return;
    }

    const formData = new FormData();
    formData.append('image', file);
    this.isLoading = true;
    this._service
      .uploadIllustrator(formData, this.categorie.id)
      .subscribe((response) => {
        if (
          response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 ||
          response.statusCode === API_RESPONSE_STATUS.SUCCESS
        ) {
          this.isLoading = false;

          this._notificationService
            .success('Information', response.statusMessage)
            .onClose.subscribe(() => {
              window.location.reload();
            });
        } else {
          this.isLoading = false;

          const message =
            response.statusMessage ||
            "Une erreur est survenue lors de la modification de l'image. Veuillez réessayer plus tard.";

          this._notificationService.error('Erreur', message);
        }
      });
  }
}
