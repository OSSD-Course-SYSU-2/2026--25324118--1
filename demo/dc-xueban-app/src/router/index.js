import { createRouter, createWebHashHistory } from 'vue-router'

const routes = [
  {
    path: '/',
    name: 'Home',
    component: () => import('../views/Home.vue')
  },
  {
    path: '/teacher',
    name: 'Teacher',
    component: () => import('../views/TeacherList.vue')
  },
  {
    path: '/parent',
    name: 'Parent',
    component: () => import('../views/ParentPost.vue')
  },
  {
    path: '/student',
    name: 'Student',
    component: () => import('../views/StudentFind.vue')
  },
  {
    path: '/mine',
    name: 'Mine',
    component: () => import('../views/Mine.vue')
  },
  {
    path: '/student-auth',
    name: 'StudentAuth',
    component: () => import('../views/StudentAuth.vue')
  }
]

const router = createRouter({
  history: createWebHashHistory(),
  routes
})

export default router