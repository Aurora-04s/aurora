import Layout from '@/layout/index.vue'
import router from '@/router'
import store from '@/store'
import axios from 'axios'
import Vue from 'vue'

export function generaMenu() {
  axios.get('/api/admin/user/menus').then(({ data }) => {
    if (data.flag) {
      let userMenus = data.data
      userMenus.forEach((item) => {
        if (item.icon != null) {
          item.icon = 'iconfont ' + item.icon
        }
        if (item.component == 'Layout') {
          item.component = Layout
        } else {
          item.component = loadView(item.component)
        }
        if (item.children && item.children.length > 0) {
          item.children.forEach((route) => {
            route.icon = 'iconfont ' + route.icon
            route.component = loadView(route.component)
            if (route.path && route.path.includes(':')) {
              route.hidden = true
            }
          })
        }
        if (item.path && item.path.includes(':')) {
          item.hidden = true
        }
      })
      store.commit('saveUserMenus', userMenus)
      userMenus.forEach((item) => {
        if (item.path == '/') {
          let home = { ...item, path: '' }
          router.addRoute({
            path: '/',
            component: Layout,
            children: [home],
          })
        } else {
          router.addRoute(item)
        }
      })
    } else {
      Vue.prototype.$message.error(data.message)
      router.push({ path: '/login' })
    }
  })
}

export const loadView = (view) => {
  return (resolve) => require([`@/views${view}`], resolve)
}
