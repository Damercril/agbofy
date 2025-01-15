import { Component, OnInit } from '@angular/core';
import { FormGroup } from '@angular/forms';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzFormModule } from 'ng-zorro-antd/form';

@Component({
    selector: 'app-create-account',
    templateUrl: './create-account.component.html',
    styleUrls: ['./create-account.component.scss'],
    standalone: true,
    imports: [NzFormModule, NzGridModule, NzButtonModule, NzInputModule, NzWaveModule]
})
export class CreateAccountComponent implements OnInit {

  validateForm!: FormGroup<any>;

  ngOnInit(): void {
    
  }

  submitForm(){

  }

}
