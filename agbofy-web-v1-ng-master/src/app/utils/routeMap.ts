export const routeMap = {
  auth: {
    login: '/',
    register: '/auth/register',
    forgot: '/auth/forgot',
    changePassword: '/change-password',
    // valide: '/auth/define-new',
  },

  dashboard: 'dashboard',
  shopsSelections: 'shops',
  marketingMessage: 'marketing-messages',
  catalog: {
    list: 'catalog/list',
    create: 'catalog/create',
    edit: 'catalog/edit',
    show: 'catalog/show',
  },
  category: {
    list: 'category/list',
    create: 'category/create',
    show: 'category/show',
    edit: 'category/edit',
  },

  delivery: {
    list: 'delyvery/list',
    create: 'delyvery/create',
    edit: 'delyvery/edit',
    show: 'delyvery/show',
  },

  orders: {
    list: 'orders',
    details: 'orders/show',
  },

  works: 'work/list',

  subscription: 'subscription',

  params: 'settings',
  merchantProfile: 'merchant',
  cgu: 'cgu',
  editPassword: 'edit-my-password',
  deleteAccount: 'delete-merchant-account',

  myApplication: {
    list: 'my-applications',
  },
  assistance: {
    list: 'assistance',
  },
  inventory: {
    list: 'inventory/list',
  },

  notifications: {
    list: 'notifications/list',
    show: 'notifications/show',
  },
};
