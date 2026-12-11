import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.ikoo09.wamanagerpro',
  appName: 'WA Manager PRO',
  webDir: 'www',
  server: {
    url: 'https://wa-manager-git-main-nicodamara0909-1884s-projects.vercel.app',
    cleartext: false,
    androidScheme: 'https'
  }
};

export default config;
