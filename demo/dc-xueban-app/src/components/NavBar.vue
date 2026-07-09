<template>
  <div class="nav-bar">
    <div class="nav-back" @click="goBack">
      <span class="back-arrow">‹</span>
      <span class="back-text">返回</span>
    </div>
    <div class="nav-title">{{ title }}</div>
    <div class="nav-placeholder"></div>
  </div>
</template>

<script setup>
import { useRouter } from 'vue-router'

defineProps({
  title: {
    type: String,
    default: ''
  }
})

const router = useRouter()

const goBack = () => {
  if (window.history.length > 1) {
    router.back()
  } else {
    router.push('/')
  }
}
</script>

<style scoped>
.nav-bar {
  position: sticky;
  top: 0;
  z-index: 50;
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 48px;
  padding: 0 16px;
  background: var(--primary);
  color: #fff;
}

.nav-back {
  display: flex;
  align-items: center;
  cursor: pointer;
  min-width: 60px;
}

.back-arrow {
  font-size: 24px;
  font-weight: 300;
  margin-right: 2px;
}

.back-text {
  font-size: 14px;
}

.nav-title {
  font-size: 16px;
  font-weight: 600;
  text-align: center;
  flex: 1;
}

.nav-placeholder {
  min-width: 60px;
}

@media (min-width: 768px) {
  .nav-bar {
    height: 56px;
    padding: 0 24px;
  }

  .nav-title {
    font-size: 18px;
  }
}
</style>