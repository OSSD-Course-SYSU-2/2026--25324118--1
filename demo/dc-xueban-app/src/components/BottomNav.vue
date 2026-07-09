<template>
  <div class="bottom-nav">
    <div
      class="nav-item"
      :class="{ 'nav-active': active === 'home' }"
      @click="goTo('/')"
    >
      <div class="nav-icon">首</div>
      <div class="nav-label">首页</div>
    </div>
    <div
      class="nav-item"
      :class="{ 'nav-active': active === 'mine' }"
      @click="goTo('/mine')"
    >
      <div class="nav-icon">我</div>
      <div class="nav-label">我的</div>
    </div>
  </div>
</template>

<script setup>
import { useRouter } from 'vue-router'

defineProps({
  active: {
    type: String,
    default: 'home'
  }
})

const router = useRouter()

const goTo = (path) => {
  router.push(path)
}
</script>

<style scoped>
.bottom-nav {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: calc(60px + var(--safe-bottom));
  padding-bottom: var(--safe-bottom);
  background: #fff;
  display: flex;
  border-top: 1px solid #eee;
  z-index: 100;
}

.nav-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  color: var(--text-hint);
  cursor: pointer;
  transition: color 0.2s;
  -webkit-user-select: none;
  user-select: none;
}

.nav-item.nav-active {
  color: var(--primary);
}

.nav-icon {
  font-size: 20px;
  font-weight: 700;
}

.nav-label {
  font-size: 11px;
  margin-top: 2px;
}

@media (min-width: 768px) {
  .bottom-nav {
    height: calc(68px + var(--safe-bottom));
  }

  .nav-icon {
    font-size: 24px;
  }

  .nav-label {
    font-size: 13px;
  }
}
</style>