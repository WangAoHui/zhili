/**
 * API request parameter types
 */
export interface NewsListParams {
  categoryId?: string;
  keyword?: string;
  page: number;
  pageSize: number;
  sortType?: 'latest' | 'hot' | 'recommend';
}

export interface NewsDetailParams {
  newsId: string;
}

export interface CommentParams {
  newsId: string;
  page: number;
  pageSize: number;
}

export interface CommentPostParams {
  newsId: string;
  content: string;
  parentId?: string;
}

export interface UserFollowParams {
  userId: string;
}

export interface SearchParams {
  keyword: string;
  type?: 'news' | 'video' | 'user';
  page: number;
  pageSize: number;
}
