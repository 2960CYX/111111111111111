<script setup lang="ts">
// 侧边栏占位组件，后续可替换为真实数据来源
const tags = ['Vue 3', 'Vite', 'Tailwind', 'RuoYi', 'TypeScript', 'Spring Boot']
const categories = [
  { name: '技术分享', count: 10 },
  { name: 'Java', count: 5 },
  { name: '前端开发', count: 5 },
  { name: '生活随笔', count: 3 },
]
</script>

<template>
  <aside class="space-y-6">
    <!-- 博主信息 -->
    <section class="rounded-lg border border-gray-200 dark:border-gray-800 p-4">
      <div class="flex items-center gap-3">
        <div class="w-10 h-10 rounded-full bg-gray-200 dark:bg-gray-800" />
        <div>
          <div class="font-semibold">CYX</div>
          <div class="text-sm text-gray-500">Keep it simple and clean.</div>
        </div>
      </div>
    </section>

    <!-- 分类列表 -->
    <section class="rounded-lg border border-gray-200 dark:border-gray-800 p-4">
      <h4 class="font-semibold">文章分类</h4>
      <ul class="mt-3 space-y-2 text-sm">
        <li v-for="c in categories" :key="c.name" class="flex justify-between">
          <span>{{ c.name }}</span>
          <span class="text-gray-400">({{ c.count }})</span>
        </li>
      </ul>
    </section>

    <!-- 标签云 -->
    <section class="rounded-lg border border-gray-200 dark:border-gray-800 p-4">
      <h4 class="font-semibold">标签云</h4>
      <div class="mt-3 flex flex-wrap gap-2">
        <span
          v-for="t in tags"
          :key="t"
          class="px-2 py-1 text-xs rounded"
          :class="[
            'text-blue-600 bg-blue-50 dark:bg-blue-900/20',
          ]"
        >
          # {{ t }}
        </span>
      </div>
    </section>
  </aside>
</template>