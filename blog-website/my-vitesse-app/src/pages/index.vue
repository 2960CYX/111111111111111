<script setup lang="ts">
import ArticleCard from '~/components/ArticleCard.vue'
import Sidebar from '~/components/Sidebar.vue'
import type { ArticleType } from '~/types/article'

useHead({ title: '首页 · MyBlog' })

const articles: ArticleType[] = [
  {
    id: 1,
    slug: 'vitesse-vue3-blog-front',
    title: '用 Vitesse 打造现代化 Vue 3 博客前台',
    summary: '介绍如何用 Vite、UnoCSS/Tailwind、TypeScript 构建响应式博客前台，并对接 RuoYi 后端。',
    category: '前端开发',
    publishTime: '2025-01-20',
    viewCount: 1024,
    author: 'CYX',
    tags: ['Vue 3', 'Vitesse', 'Tailwind'],
    cover: 'https://picsum.photos/seed/vitesse/800/400',
    isTop: true,
  },
  {
    id: 2,
    slug: 'ruoyi-blog-backend',
    title: 'RuoYi 博客后端设计与实践',
    summary: '基于 RuoYi 的文章、分类、标签与评论模型设计，以及接口约定。',
    category: 'Java',
    publishTime: '2025-01-18',
    viewCount: 866,
    author: 'CYX',
    tags: ['RuoYi', 'Spring Boot'],
    cover: 'https://picsum.photos/seed/ruoyi/800/400',
  },
  {
    id: 3,
    slug: 'tailwind-typography-line-clamp',
    title: '排版更优雅：Typography 与摘要的 Line Clamp',
    summary: '使用 typography 美化 Markdown 渲染后的正文，结合 line-clamp 让摘要更清爽。',
    category: '前端开发',
    publishTime: '2025-01-15',
    viewCount: 542,
    author: 'CYX',
    tags: ['Tailwind', 'UnoCSS'],
    cover: 'https://picsum.photos/seed/typography/800/400',
  },
]

const pinned = computed(() => articles.filter(a => a.isTop))
const normal = computed(() => articles.filter(a => !a.isTop))
</script>

<template>
  <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
    <!-- Main -->
    <section class="lg:col-span-2 space-y-6">
      <!-- 置顶文章 -->
      <div v-if="pinned.length" class="space-y-4">
        <div class="text-sm text-teal-600 font-semibold">置顶文章</div>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <ArticleCard v-for="a in pinned" :key="a.id" :article="a" />
        </div>
      </div>

      <!-- 最新文章列表 -->
      <div class="space-y-4">
        <div class="text-sm text-gray-500">最新文章</div>
        <div class="grid grid-cols-1 gap-4">
          <ArticleCard v-for="a in normal" :key="a.id" :article="a" />
        </div>
      </div>

      <!-- 分页（占位） -->
      <div class="mt-4 flex justify-center gap-2">
        <button class="btn" disabled>上一页</button>
        <button class="btn">下一页</button>
      </div>
    </section>

    <!-- Sidebar -->
    <aside>
      <Sidebar />
    </aside>
  </div>
</template>

<route lang="yaml">
meta:
  layout: default
</route>
