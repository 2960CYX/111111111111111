<script setup lang="ts">
const mobileOpen = ref(false)

const navItems = [
  { name: '首页', to: '/' },
  { name: '分类', to: '/category' },
  { name: '关于我', to: '/about' },
]

function toggleMenu() {
  mobileOpen.value = !mobileOpen.value
}
</script>

<template>
  <div min-h-screen flex flex-col text="gray-700 dark:gray-200">
    <!-- Header -->
    <header class="sticky top-0 z-50 backdrop-blur-sm border-b border-gray-200/60 dark:border-gray-800/60" :class="'bg-white/70 dark:bg-black/30'">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="h-14 flex items-center justify-between">
          <RouterLink to="/" class="font-bold text-lg">MyBlog</RouterLink>
          <!-- Desktop Nav -->
          <nav class="hidden md:flex items-center gap-6 text-sm">
            <RouterLink v-for="item in navItems" :key="item.to" :to="item.to" class="hover:text-teal-600 transition-colors">
              {{ item.name }}
            </RouterLink>
          </nav>
          <!-- Mobile button -->
          <button class="md:hidden icon-btn" aria-label="menu" @click="toggleMenu">
            <div i-carbon-menu />
          </button>
        </div>
      </div>
      <!-- Mobile Nav -->
      <div v-if="mobileOpen" class="md:hidden border-t border-gray-200 dark:border-gray-800">
        <nav class="px-4 py-3 flex flex-col gap-2">
          <RouterLink
            v-for="item in navItems"
            :key="item.to"
            :to="item.to"
            class="py-2 px-2 rounded hover:bg-gray-100 dark:hover:bg-gray-900"
            @click="mobileOpen = false"
          >
            {{ item.name }}
          </RouterLink>
        </nav>
      </div>
    </header>

    <!-- Main -->
    <main class="flex-1">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 lg:py-10">
        <RouterView />
      </div>
    </main>

    <!-- Footer -->
    <footer class="py-8 mt-2 text-center text-gray-500">
      <div>© 2025 MyBlog. All rights reserved.</div>
      <div class="mt-1">Powered by RuoYi &amp; Vitesse</div>
      <div class="mt-3 flex justify-center gap-4 text-xl">
        <a rel="noreferrer" href="https://github.com/" target="_blank" class="icon-btn" title="GitHub">
          <div i-carbon-logo-github />
        </a>
        <a rel="noreferrer" href="https://gitee.com/" target="_blank" class="icon-btn" title="Gitee">
          <div i-carbon-logo-github />
        </a>
      </div>
    </footer>
  </div>
  
</template>
