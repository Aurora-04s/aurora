<template>
  <div>
    <Breadcrumb :current="t('menu.toolbox')" />
    <div class="flex flex-col">
      <div class="post-header">
        <h1 class="post-title text-white uppercase">{{ t('titles.toolbox') }}</h1>
      </div>
      <div class="main-grid">
        <div class="relative">
          <div class="tool-grid">
            <div class="tool-card" v-for="tool in tools" :key="tool.path" @click="go(tool.path)">
              <div class="tool-icon">{{ tool.icon }}</div>
              <div class="tool-name">{{ t(`menu.${tool.key}`) }}</div>
              <div class="tool-desc">{{ tool.desc }}</div>
            </div>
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
import { defineComponent } from 'vue'
import { useI18n } from 'vue-i18n'
import { useRouter } from 'vue-router'
import { Sidebar, Profile } from '../../components/Sidebar'
import Breadcrumb from '@/components/Breadcrumb.vue'

export default defineComponent({
  name: 'Toolbox',
  components: { Breadcrumb, Sidebar, Profile },
  setup() {
    const { t } = useI18n()
    const router = useRouter()
    const tools = [
      { key: 'ocr', icon: '📝', path: '/toolbox/ocr', desc: t('titles.ocr_desc') }
    ]
    const go = (path: string) => router.push(path)
    return { t, tools, go }
  }
})
</script>

<style scoped>
.tool-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
  gap: 16px;
  padding: 24px 0;
}
.tool-card {
  background: var(--ob-deep-800, #1a1a2e);
  border-radius: 12px;
  padding: 24px 16px;
  text-align: center;
  cursor: pointer;
  transition: transform 0.2s, box-shadow 0.2s;
}
.tool-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0,0,0,0.3);
}
.tool-icon {
  font-size: 36px;
  margin-bottom: 8px;
}
.tool-name {
  font-size: 14px;
  font-weight: 600;
  color: #e0e0e0;
  margin-bottom: 4px;
}
.tool-desc {
  font-size: 12px;
  color: #999;
}
</style>
