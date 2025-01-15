import { ComponentFixture, TestBed } from '@angular/core/testing';

import { DeviceEmulatorComponent } from './device-emulator.component';

describe('DeviceEmulatorComponent', () => {
  let component: DeviceEmulatorComponent;
  let fixture: ComponentFixture<DeviceEmulatorComponent>;

  beforeEach(() => {
    TestBed.configureTestingModule({
    imports: [DeviceEmulatorComponent]
});
    fixture = TestBed.createComponent(DeviceEmulatorComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
