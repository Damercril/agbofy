import { Component, OnInit } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzFormModule } from 'ng-zorro-antd/form';

@Component({
    selector: 'app-new-login',
    templateUrl: './new-login.component.html',
    styleUrls: ['./new-login.component.scss'],
    standalone: true,
    imports: [NzFormModule, NzGridModule, NzButtonModule, NzInputModule, NzWaveModule]
})
export class NewLoginComponent implements OnInit {

  validateForm!: FormGroup<any>;

  ngOnInit(): void {
    
  }

  submitForm(){

  }

}
