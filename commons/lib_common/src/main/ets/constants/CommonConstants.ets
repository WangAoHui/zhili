/**
 * Common constants for the app
 */
export const CommonConstants = {
  BASE_URL: 'https://api.zhili.com',
  TIMEOUT: 10000,
  PAGE_SIZE: 20,
  MAX_PAGE_SIZE: 50,
  CACHE_DURATION: 300,
  RETRY_COUNT: 3,
  DEBOUNCE_TIME: 300
} as const;

export enum TabType {
  NEWS = 'news',
  VIDEO = 'video',
  INTERACTION = 'interaction',
  MINE = 'mine'
}

export enum SortType {
  LATEST = 'latest',
  HOT = 'hot',
  RECOMMEND = 'recommend'
}
