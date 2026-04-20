// News types
export interface NewsItem {
  id: number;
  title: string;
  summary: string;
  coverUrl: string;
  author: string;
  publishTime: string;
  viewCount: number;
  likeCount: number;
  category: string;
}

// User types
export interface UserInfo {
  id: number;
  nickname: string;
  avatar: string;
  bio: string;
  followers: number;
  following: number;
  likes: number;
}

// Video types
export interface VideoItem {
  id: number;
  title: string;
  author: string;
  thumbnail: string;
  duration: string;
  views: number;
  likes: number;
  comments: number;
}

// Interaction types
export interface PostItem {
  id: number;
  author: string;
  content: string;
  images: string[];
  likes: number;
  comments: number;
  shares: number;
  time: string;
}

// Comment types
export interface CommentItem {
  id: number;
  user: string;
  content: string;
  likes: number;
  time: string;
  replies: ReplyItem[];
}

export interface ReplyItem {
  user: string;
  content: string;
}

// Message types
export interface MessageItem {
  id: number;
  type: string;
  title: string;
  content: string;
  time: string;
  isRead: boolean;
}

// API response types
export interface ApiResponse<T> {
  code: number;
  message: string;
  data: T;
}

export interface PageResponse<T> {
  list: T[];
  total: number;
  page: number;
  pageSize: number;
}
