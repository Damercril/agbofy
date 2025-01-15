import { IBaseEntity } from './ibase-entity';

export interface IUser extends IBaseEntity {
  firstName: string | null;
  lastName: string | null;
  avatar: null;
  gender: null;
  externalAuthIdentifier: null;
  email: string | null;
  phone: string;
  emailVerified: boolean;
  emailVerifiedAt: null;
  pseudonyme: null;
  password: string;
  verificationState: string;
  lastAccountStateChangeDate: null;
  accountCreateWithRS: null;
  accountWithRS: null;
  lastAccountWithRSToken: null;
  lastAccountWithRSTokenDate: null;
}
