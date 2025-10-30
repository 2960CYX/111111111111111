export interface ArticleType {
  id: number
  slug: string
  title: string
  summary: string
  category: string
  publishTime: string
  viewCount: number
  author?: string
  tags?: string[]
  cover?: string
  isTop?: boolean
}