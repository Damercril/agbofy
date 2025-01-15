import { AbstractControl, ValidatorFn } from '@angular/forms';

export function numericValidator(): ValidatorFn {
  return (control: AbstractControl): { [key: string]: any } | null => {
    // Utilisation de l'expression régulière pour vérifier si la valeur est composée uniquement de chiffres
    const numericRegex = /^[0-9]+$/;

    // Vérification si la valeur du contrôle correspond au motif
    const isValid = numericRegex.test(control.value);

    // Si la valeur n'est pas valide, retourne un objet d'erreur
    return isValid ? null : { numeric: { value: control.value } };
  };
}
