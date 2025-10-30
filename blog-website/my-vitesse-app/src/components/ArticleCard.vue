<script setup lang="ts">
import type { ArticleType } from '~/types/article'

const props = defineProps<{ article: ArticleType }>()
</script>

<template>
  <article class="group rounded-lg shadow-md overflow-hidden bg-white dark:bg-[#1b1b1b] transition-all duration-300 hover:shadow-xl hover:-translate-y-1">
    <!-- Cover -->
    <RouterLink :to="`/article/${props.article.slug}`" class="block">
      <img v-if="props.article.cover" :src="props.article.cover" alt="cover" class="w-full h-40 object-cover">
      <div v-else class="w-full h-40 bg-gray-100 dark:bg-gray-900 flex items-center justify-center text-gray-400">No Cover</div>
    </RouterLink>

    <!-- Body -->
    <div class="p-4">
      <div class="text-blue-500 font-semibold text-sm">{{ props.article.category }}</div>
      <RouterLink :to="`/article/${props.article.slug}`" class="block">
        <h3 class="text-lg font-bold mt-2 group-hover:text-blue-600">{{ props.article.title }}</h3>
      </RouterLink>
      <p class="text-gray-600 dark:text-gray-400 mt-2 line-clamp-2">
        {{ props.article.summary }}
      </p>

      <div class="mt-4 text-sm text-gray-400 flex items-center gap-4">
        <span>{{ props.article.publishTime }}</span>
        <span>·</span>
        <span>{{ props.article.viewCount }} 次浏览</span>
      </div>

      <div v-if="props.article.tags?.length" class="mt-3 flex flex-wrap gap-2">
        <span v-for="tag in props.article.tags" :key="tag" class="px-2 py-1 text-xs rounded bg-teal-50 text-teal-600 dark:bg-teal-900/30">
          # {{ tag }}
        </span>
      </div>
    </div>
  </article>
</template>