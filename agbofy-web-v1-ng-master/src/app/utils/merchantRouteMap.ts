export const merchantRouteMap = {
  auth: {
    login: '/',
  },

  dashboard: 'merchant-account-dashboard',
  shops: {
    list: '/merchant-account-dashboard/shops/list',
    create: '/merchant-account-dashboard/shops/create',
    show: '/merchant-account-dashboard/shops/show',
    edit: '/merchant-account-dashboard/shops/edit',
  },

  security: {
    index: '/merchant-account-dashboard/security',
  },

  profile: {
    index: 'merchant-account-dashboard/profil',
    edit: 'merchant-account-dashboard/profile/edit',
  },
};
