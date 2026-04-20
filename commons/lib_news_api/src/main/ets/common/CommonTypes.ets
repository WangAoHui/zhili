/**
 * Common types and interfaces for news API
 */
export interface ApiResponse<T> {
  code: number;
  message: string;
  data: T;
  timestamp: number;
}

export interface PaginationParams {
  page: number;
  pageSize: number;
}

export interface PaginationResult<T> {
  list: T[];
  total: number;
  page: number;
  pageSize: number;
  hasMore: boolean;
}

export function isSuccessResponse<T>(response: ApiResponse<T>): boolean {
  return response.code === 0;
}
