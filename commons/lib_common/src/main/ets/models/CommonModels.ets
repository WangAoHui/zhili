/**
 * Common data models
 */
export interface UserInfo {
  userId: string;
  nickname: string;
  avatar: string;
  phone: string;
  email: string;
  bio: string;
  followersCount: number;
  followingCount: number;
  postsCount: number;
  likesCount: number;
  isVerified: boolean;
  level: number;
}

export interface BaseItem {
  id: string;
  title: string;
  coverUrl: string;
  publishTime: number;
  author: AuthorInfo;
}

export interface AuthorInfo {
  id: string;
  name: string;
  avatar: string;
  isFollowed: boolean;
}

export interface ApiResult<T> {
  code: number;
  message: string;
  data: T;
  timestamp: number;
}

export interface PageData<T> {
  list: T[];
  total: number;
  currentPage: number;
  pageSize: number;
  totalPages: number;
}
