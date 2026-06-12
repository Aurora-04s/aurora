<template>
  <div>
    <Breadcrumb :current="t('menu.ocr')" />
    <div class="flex flex-col">
      <div class="post-header">
        <h1 class="post-title text-white uppercase">{{ t('titles.ocr') }}</h1>
      </div>
      <div class="main-grid">
        <div class="relative">
          <div class="ocr-container">
            <div class="upload-area" @drop.prevent="onDrop" @dragover.prevent @click="openFilePicker">
              <input ref="fileInput" type="file" accept="image/*" style="display:none" @change="onFileSelected" />
              <div v-if="!previewUrl" class="upload-placeholder">
                <div class="upload-icon"></div>
                <div>{{ t('ocr.click_or_drop') }}</div>
              </div>
              <img v-else :src="previewUrl" class="preview-img" />
            </div>
            <button class="ocr-btn" :disabled="!previewUrl || loading" @click="doOcr">
              {{ loading ? t('ocr.recognizing') : t('ocr.recognize') }}
            </button>
            <div v-if="result" class="result-area">
              <div class="result-header">{{ t('ocr.result') }}</div>
              <div class="result-content">{{ result }}</div>
              <button class="copy-btn" @click="copyResult">{{ t('ocr.copy') }}</button>
            </div>
            <div v-if="error" class="error-msg">{{ error }}</div>
          </div>
        </div>
        <div class="col-span-1">
          <Sidebar>
            <Profile />
          </Sidebar>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts">
import { defineComponent, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import { Sidebar, Profile } from '../../components/Sidebar'
import Breadcrumb from '@/components/Breadcrumb.vue'
import api from '@/api/api'

export default defineComponent({
  name: 'Ocr',
  components: { Breadcrumb, Sidebar, Profile },
  setup() {
    const { t } = useI18n()
    const fileInput = ref<HTMLInputElement | null>(null)
    const previewUrl = ref('')
    const result = ref('')
    const error = ref('')
    const loading = ref(false)
    let selectedFile: File | null = null

    const openFilePicker = () => fileInput.value?.click()
    const onFileSelected = (e: Event) => {
      const files = (e.target as HTMLInputElement).files
      if (files && files[0]) setFile(files[0])
    }
    const onDrop = (e: DragEvent) => {
      const files = e.dataTransfer?.files
      if (files && files[0]) setFile(files[0])
    }
    const setFile = (file: File) => {
      selectedFile = file
      previewUrl.value = URL.createObjectURL(file)
      result.value = ''
      error.value = ''
    }
    const doOcr = async () => {
      if (!selectedFile) return
      loading.value = true
      error.value = ''
      try {
        const res = await api.ocr(selectedFile)
        result.value = res.data.data || ''
      } catch (e: any) {
        error.value = e?.response?.data?.message || t('ocr.failed')
      } finally {
        loading.value = false
      }
    }
    const copyResult = async () => {
      try {
        await navigator.clipboard.writeText(result.value)
      } catch {
        const ta = document.createElement('textarea')
        ta.value = result.value
        document.body.appendChild(ta)
        ta.select()
        document.execCommand('copy')
        document.body.removeChild(ta)
      }
    }
    return { t, fileInput, previewUrl, result, error, loading, openFilePicker, onFileSelected, onDrop, doOcr, copyResult }
  }
})
</script>

<style scoped>
.ocr-container {
  padding: 24px 0;
}
.upload-area {
  border: 2px dashed #444;
  border-radius: 12px;
  padding: 48px 24px;
  text-align: center;
  cursor: pointer;
  transition: border-color 0.2s;
  background: var(--ob-deep-800, #1a1a2e);
}
.upload-area:hover {
  border-color: var(--ob-bright, #3b82f6);
}
.upload-placeholder .upload-icon {
  font-size: 48px;
  margin-bottom: 8px;
}
.preview-img {
  max-height: 300px;
  max-width: 100%;
  border-radius: 8px;
}
.ocr-btn {
  display: block;
  margin: 16px auto;
  padding: 10px 32px;
  border: none;
  border-radius: 8px;
  background: var(--ob-bright, #3b82f6);
  color: #fff;
  font-size: 14px;
  cursor: pointer;
  transition: opacity 0.2s;
}
.ocr-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}
.result-area {
  margin-top: 16px;
  background: var(--ob-deep-800, #1a1a2e);
  border-radius: 12px;
  padding: 20px;
}
.result-header {
  font-size: 13px;
  font-weight: 600;
  color: #aaa;
  margin-bottom: 8px;
  text-transform: uppercase;
}
.result-content {
  font-size: 14px;
  line-height: 1.7;
  white-space: pre-wrap;
  color: #e0e0e0;
  max-height: 400px;
  overflow-y: auto;
}
.copy-btn {
  display: inline-block;
  margin-top: 12px;
  padding: 6px 20px;
  border: 1px solid #555;
  border-radius: 6px;
  background: transparent;
  color: #ccc;
  font-size: 12px;
  cursor: pointer;
  transition: border-color 0.2s;
}
.copy-btn:hover {
  border-color: var(--ob-bright, #3b82f6);
  color: var(--ob-bright, #3b82f6);
}
.error-msg {
  margin-top: 12px;
  color: #f87171;
  font-size: 13px;
  text-align: center;
}
</style>
