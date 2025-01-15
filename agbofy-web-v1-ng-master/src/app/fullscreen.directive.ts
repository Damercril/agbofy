import { Directive, ElementRef, HostListener } from '@angular/core';

@Directive({
    selector: '[appFullscreen]',
    standalone: true,
})
export class FullscreenDirective {
  constructor(private elementRef: ElementRef) {}

  @HostListener('click')
  onClick() {
    const elem = this.elementRef.nativeElement;

    if (!document.fullscreenElement) {
      if (elem.requestFullscreen) {
        elem.requestFullscreen();
      } else if (elem.mozRequestFullScreen) {
        /* Firefox */
        elem.mozRequestFullScreen();
      } else if (elem.webkitRequestFullscreen) {
        /* Chrome, Safari, and Opera */
        elem.webkitRequestFullscreen();
      } else if (elem.msRequestFullscreen) {
        /* IE/Edge */
        elem.msRequestFullscreen();
      }
    }
  }
}
