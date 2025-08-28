<template>
    <!-- Hero Section -->
    <div 
      v-if="currentView === 'home'"
      class="relative h-80 hero-section flex items-center justify-center"
      :style="{ backgroundImage: `url('https://hebbkx1anhila5yf.public.blob.vercel-storage.com/%E6%88%AA%E5%B1%8F-0-CK7fVOAjFrZUeuDN3xEFF8vTU1qQVQ.png')` }"
    >
      <div class="absolute inset-0 hero-overlay"></div>
      <h1 class="relative text-white text-8xl font-serif italic">blog</h1>
    </div>
</template>

<script setup>
    import '../styles.css'
</script>