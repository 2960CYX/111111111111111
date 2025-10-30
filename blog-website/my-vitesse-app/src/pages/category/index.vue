<script setup lang="ts">
useHead({ title: '文章分类 · MyBlog' })

const categories = [
  { name: '技术分享', count: 10, children: [
    { name: 'Java', count: 5 },
    { name: '前端开发', count: 5 },
  ] },
  { name: '生活随笔', count: 3 },
]
</script>

<template>
  <section>
    <h1 class="text-2xl font-bold">文章分类</h1>
    <div class="mt-4 space-y-4">
      <div v-for="c in categories" :key="c.name" class="rounded-lg border border-gray-200 dark:border-gray-800 p-4">
        <div class="font-semibold">
          {{ c.name }} <span class="text-gray-400">({{ c.count }})</span>
        </div>
        <ul v-if="c.children" class="mt-2 ml-4 list-disc space-y-1 text-sm">
          <li v-for="child in c.children" :key="child.name">
            {{ child.name }} <span class="text-gray-400">({{ child.count }})</span>
          </li>
        </ul>
      </div>
    </div>
  </section>
</template>

<route lang="yaml">
meta:
  layout: default
</route>