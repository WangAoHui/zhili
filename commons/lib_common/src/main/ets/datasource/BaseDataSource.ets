/**
 * Common data source interface
 */
export interface DataSource<T> {
  fetchData(page: number, pageSize: number): Promise<PagedResult<T>>;
  refresh(): Promise<void>;
  loadMore(): Promise<void>;
}

export interface PagedResult<T> {
  items: T[];
  total: number;
  page: number;
  pageSize: number;
  hasMore: boolean;
}

export class BaseDataSource<T> implements DataSource<T> {
  private data: T[] = [];
  private currentPage: number = 1;
  private pageSize: number = 20;
  private isLoading: boolean = false;
  private hasMore: boolean = true;

  async fetchData(page: number, pageSize: number): Promise<PagedResult<T>> {
    return {
      items: this.data,
      total: this.data.length,
      page: page,
      pageSize: pageSize,
      hasMore: this.hasMore
    };
  }

  async refresh(): Promise<void> {
    this.isLoading = true;
    this.currentPage = 1;
    this.hasMore = true;
    this.isLoading = false;
  }

  async loadMore(): Promise<void> {
    if (this.isLoading || !this.hasMore) {
      return;
    }
    this.isLoading = true;
    this.currentPage++;
    this.isLoading = false;
  }

  setData(data: T[]): void {
    this.data = data;
  }

  getData(): T[] {
    return this.data;
  }

  getHasMore(): boolean {
    return this.hasMore;
  }

  setHasMore(hasMore: boolean): void {
    this.hasMore = hasMore;
  }

  reset(): void {
    this.data = [];
    this.currentPage = 1;
    this.isLoading = false;
    this.hasMore = true;
  }
}
