<template>
  <div class="min-h-screen bg-white">
    <!-- Hero Section -->
    <div 
      v-if="currentView === 'home'"
      class="relative h-80 hero-section flex items-center justify-center"
      :style="{ backgroundImage: `url('https://hebbkx1anhila5yf.public.blob.vercel-storage.com/%E6%88%AA%E5%B1%8F-0-CK7fVOAjFrZUeuDN3xEFF8vTU1qQVQ.png')` }"
    >
      <div class="absolute inset-0 hero-overlay"></div>
      <h1 class="relative text-white text-8xl font-serif italic">blog</h1>
    </div>

    <!-- Home View -->
    <div v-if="currentView === 'home'" class="max-w-6xl mx-auto px-6 py-12">
      <div class="flex items-center justify-between mb-12">
        <h2 class="text-4xl font-serif italic text-gray-800">latest in room makeovers</h2>
        <button 
          @click="openEditor"
          class="btn-primary"
        >
          Add New Article
        </button>
      </div>
      
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8">
        <div 
          v-for="article in articles" 
          :key="article.id"
          @click="openArticle(article)"
          class="cursor-pointer article-grid-item"
        >
          <div class="overflow-hidden rounded-lg mb-4">
            <img 
              :src="article.image" 
              :alt="article.title"
              class="w-full h-64 object-cover article-image"
            />
          </div>
          <h3 class="text-lg font-serif text-gray-800 group-hover:text-gray-600 transition-colors">
            {{ article.title }}
          </h3>
        </div>
      </div>
    </div>

    <!-- Article Editor View -->
    <div v-if="currentView === 'editor'" class="max-w-4xl mx-auto px-6 py-8">
      <button 
        @click="goHome"
        class="mb-8 flex items-center text-gray-600 hover:text-gray-800 transition-colors"
      >
        <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
        </svg>
        Back to articles
      </button>

      <h1 class="text-4xl font-serif mb-8 text-gray-800">Create New Article</h1>
      
      <!-- Title Input -->
      <div class="mb-8">
        <label class="block text-lg font-medium text-gray-700 mb-2">Article Title</label>
        <input 
          v-model="newArticle.title"
          type="text" 
          placeholder="Enter article title..."
          class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-gray-500 focus:border-transparent text-lg"
        />
      </div>

      <!-- Cover Image -->
      <div class="mb-8">
        <label class="block text-lg font-medium text-gray-700 mb-2">Cover Image</label>
        <input 
          v-model="newArticle.coverImage"
          type="text" 
          placeholder="Enter image URL..."
          class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-gray-500 focus:border-transparent"
        />
        <div v-if="newArticle.coverImage" class="mt-4">
          <img :src="newArticle.coverImage" alt="Cover preview" class="w-full max-w-md h-48 object-cover rounded-lg" />
        </div>
      </div>

      <!-- Content Sections -->
      <div class="mb-8">
        <label class="block text-lg font-medium text-gray-700 mb-4">Article Content</label>
        
        <div v-for="(section, index) in newArticle.content" :key="index" class="editor-section">
          <!-- Text Section -->
          <div v-if="section.type === 'text'">
            <div class="flex items-center justify-between mb-2">
              <span class="text-sm font-medium text-gray-600">Text Section</span>
              <button 
                @click="removeSection(index)"
                class="text-red-500 hover:text-red-700 text-sm"
              >
                Remove
              </button>
            </div>
            <textarea 
              v-model="section.content"
              placeholder="Enter your text content..."
              rows="4"
              class="w-full px-3 py-2 border border-gray-300 rounded focus:ring-2 focus:ring-gray-500 focus:border-transparent"
            ></textarea>
          </div>

          <!-- Image Section -->
          <div v-if="section.type === 'image'">
            <div class="flex items-center justify-between mb-2">
              <span class="text-sm font-medium text-gray-600">Image Section</span>
              <button 
                @click="removeSection(index)"
                class="text-red-500 hover:text-red-700 text-sm"
              >
                Remove
              </button>
            </div>
            <input 
              v-model="section.src"
              type="text" 
              placeholder="Enter image URL..."
              class="w-full px-3 py-2 border border-gray-300 rounded focus:ring-2 focus:ring-gray-500 focus:border-transparent mb-2"
            />
            <input 
              v-model="section.alt"
              type="text" 
              placeholder="Enter image description..."
              class="w-full px-3 py-2 border border-gray-300 rounded focus:ring-2 focus:ring-gray-500 focus:border-transparent"
            />
            <div v-if="section.src" class="mt-2">
              <img :src="section.src" :alt="section.alt" class="w-full max-w-md h-32 object-cover rounded" />
            </div>
          </div>
        </div>

        <!-- Add Section Buttons -->
        <div class="flex gap-4">
          <button 
            @click="addTextSection"
            class="btn-secondary"
          >
            Add Text Section
          </button>
          <button 
            @click="addImageSection"
            class="btn-success"
          >
            Add Image
          </button>
        </div>
      </div>

      <!-- Save Button -->
      <div class="flex justify-end">
        <button 
          @click="saveArticle"
          :disabled="!newArticle.title || !newArticle.coverImage"
          class="btn-primary disabled:bg-gray-400 disabled:cursor-not-allowed"
        >
          Save Article
        </button>
      </div>
    </div>

    <!-- Article Detail View -->
    <div v-if="currentView === 'article' && selectedArticle" class="max-w-4xl mx-auto px-6 py-8">
      <button 
        @click="goHome"
        class="mb-8 flex items-center text-gray-600 hover:text-gray-800 transition-colors"
      >
        <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
        </svg>
        Back to articles
      </button>

      <h1 class="text-5xl font-serif mb-8 text-gray-800">{{ selectedArticle.title }}</h1>
      
      <div class="prose prose-lg max-w-none">
        <div v-for="(block, index) in selectedArticle.content" :key="index" class="mb-8">
          <img 
            v-if="block.type === 'image'" 
            :src="block.src" 
            :alt="block.alt"
            class="w-full rounded-lg shadow-lg"
          />
          <p 
            v-if="block.type === 'text'" 
            class="text-gray-700 leading-relaxed text-lg"
          >
            {{ block.content }}
          </p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import './styles.css'
import { ref } from 'vue'
import 'tailwindcss'
import 'naive-ui'

const currentView = ref('home')
const selectedArticle = ref(null)

const newArticle = ref({
  title: '',
  coverImage: '',
  content: []
})

const articles = ref([
  {
    id: 1,
    title: 'Renter-friendly Bedroom',
    image: '/placeholder.svg?height=300&width=400',
    content: [
      {
        type: 'image',
        src: '/placeholder.svg?height=400&width=600&query=cozy bedroom with plants and natural light',
        alt: 'Cozy bedroom setup'
      },
      {
        type: 'text',
        content: 'Creating a beautiful bedroom space as a renter can be challenging, but with the right approach, you can transform any space into a personal sanctuary. The key is focusing on removable elements that add personality without permanent changes.'
      },
      {
        type: 'text',
        content: 'Start with textiles - they\'re your best friend when renting. Layer different textures through throw pillows, blankets, and area rugs. These elements instantly warm up a space and can be easily packed when you move.'
      },
      {
        type: 'image',
        src: '/placeholder.svg?height=300&width=500&query=bedroom with colorful textiles and pillows',
        alt: 'Bedroom with colorful textiles'
      },
      {
        type: 'text',
        content: 'Lighting plays a crucial role in creating ambiance. Instead of relying solely on overhead fixtures, incorporate table lamps, string lights, or floor lamps to create a warm, inviting atmosphere that feels uniquely yours.'
      }
    ]
  },
  {
    id: 2,
    title: 'Thrifted Office Makeover',
    image: '/placeholder.svg?height=300&width=400',
    content: [
      {
        type: 'image',
        src: '/placeholder.svg?height=400&width=600&query=before and after office transformation',
        alt: 'Office transformation'
      },
      {
        type: 'text',
        content: 'Transforming your workspace doesn\'t require a huge budget. With some creativity and strategic thrift store finds, you can create an inspiring office environment that boosts productivity and reflects your personal style.'
      },
      {
        type: 'text',
        content: 'The magic happens when you see potential in overlooked pieces. That worn wooden desk can become a statement piece with some sanding and fresh stain. Vintage filing cabinets add character while providing essential storage.'
      },
      {
        type: 'image',
        src: '/placeholder.svg?height=300&width=500&query=organized desk with vintage accessories',
        alt: 'Organized vintage desk'
      },
      {
        type: 'text',
        content: 'Don\'t forget about the power of plants and personal touches. A few well-placed succulents and meaningful artwork can transform even the most basic setup into an inspiring workspace that motivates you daily.'
      }
    ]
  },
  {
    id: 3,
    title: 'Inspired Patio',
    image: '/placeholder.svg?height=300&width=400',
    content: [
      {
        type: 'image',
        src: '/placeholder.svg?height=400&width=600&query=beautiful outdoor patio with furniture and plants',
        alt: 'Beautiful patio setup'
      },
      {
        type: 'text',
        content: 'Your outdoor space is an extension of your home, offering endless possibilities for relaxation and entertainment. Whether you have a sprawling deck or a small balcony, the right design approach can maximize both function and beauty.'
      },
      {
        type: 'text',
        content: 'Start with defining zones for different activities. Create a dining area with weather-resistant furniture, a cozy seating nook with outdoor cushions, and perhaps a small garden corner with potted plants and herbs.'
      },
      {
        type: 'image',
        src: '/placeholder.svg?height=300&width=500&query=patio dining area with plants',
        alt: 'Patio dining area'
      },
      {
        type: 'text',
        content: 'Lighting transforms your patio from a daytime space to an enchanting evening retreat. String lights, lanterns, and solar-powered fixtures create ambiance while extending the usable hours of your outdoor sanctuary.'
      }
    ]
  },
  {
    id: 4,
    title: 'Extreme Backyard',
    image: '/placeholder.svg?height=300&width=400',
    content: [
      {
        type: 'image',
        src: '/placeholder.svg?height=400&width=600&query=dramatic backyard transformation with bold colors',
        alt: 'Dramatic backyard transformation'
      },
      {
        type: 'text',
        content: 'Sometimes a space calls for bold choices and dramatic transformation. This backyard makeover embraces color, creativity, and unconventional design elements to create a truly unique outdoor experience.'
      },
      {
        type: 'text',
        content: 'The key to pulling off an extreme makeover is balancing bold elements with functional design. Bright colors and unusual materials can coexist with practical seating, storage, and entertainment areas.'
      },
      {
        type: 'image',
        src: '/placeholder.svg?height=300&width=500&query=colorful outdoor furniture and decor',
        alt: 'Colorful outdoor setup'
      },
      {
        type: 'text',
        content: 'Don\'t be afraid to mix patterns, textures, and unexpected color combinations. The result is a space that\'s not just functional, but a true expression of personality that sparks joy every time you step outside.'
      }
    ]
  }
])

const openArticle = (article) => {
  selectedArticle.value = article
  currentView.value = 'article'
}

const goHome = () => {
  currentView.value = 'home'
  selectedArticle.value = null
  newArticle.value = { title: '', coverImage: '', content: [] }
}

const openEditor = () => {
  currentView.value = 'editor'
}

const addTextSection = () => {
  newArticle.value.content.push({
    type: 'text',
    content: ''
  })
}

const addImageSection = () => {
  newArticle.value.content.push({
    type: 'image',
    src: '',
    alt: ''
  })
}

const removeSection = (index) => {
  newArticle.value.content.splice(index, 1)
}

const saveArticle = () => {
  if (newArticle.value.title && newArticle.value.coverImage) {
    const article = {
      id: articles.value.length + 1,
      title: newArticle.value.title,
      image: newArticle.coverImage,
      content: [...newArticle.value.content]
    }
    articles.value.unshift(article)
    goHome()
  }
}
</script>