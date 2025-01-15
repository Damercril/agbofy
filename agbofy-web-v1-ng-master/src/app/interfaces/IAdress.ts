import { IPosition } from './IPosition';
import { IBaseEntity } from './ibase-entity';

export interface IAddress extends IBaseEntity {
  name: null;
  telephone: any[];
  localityId: null;
  address: null;
  building: null;
  entry: null;
  appartement: null;
  position: IPosition;
  locality: null;
}
