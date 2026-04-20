/**
 * Mock HTTP service for development
 */
export class HttpMockService {
  private static instance: HttpMockService | null = null;
  private mockData: Map<string, unknown> = new Map();

  static getInstance(): HttpMockService {
    if (!HttpMockService.instance) {
      HttpMockService.instance = new HttpMockService();
    }
    return HttpMockService.instance;
  }

  /**
   * Register mock data for a URL
   */
  registerMock(url: string, data: unknown): void {
    this.mockData.set(url, data);
  }

  /**
   * Get mock data for a URL
   */
  getMock<T>(url: string): T | null {
    const data = this.mockData.get(url);
    if (data) {
      return data as T;
    }
    return null;
  }

  /**
   * Initialize default mock data
   */
  initDefaultMocks(): void {
    this.registerMock('/api/news/list', {
      list: [
        { id: '1', title: 'Mock News 1', summary: 'Summary 1' },
        { id: '2', title: 'Mock News 2', summary: 'Summary 2' },
        { id: '3', title: 'Mock News 3', summary: 'Summary 3' }
      ],
      total: 3,
      page: 1,
      pageSize: 20
    });

    this.registerMock('/api/user/info', {
      userId: 'user_001',
      nickname: 'Test User',
      avatar: ''
    });
  }

  /**
   * Clear all mock data
   */
  clearMocks(): void {
    this.mockData.clear();
  }
}
