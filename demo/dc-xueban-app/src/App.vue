<template>
  <div id="app-root">
    <router-view />
    <Popup v-if="showPopup" @close="onPopupClose" />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import Popup from './components/Popup.vue'

const showPopup = ref(false)

onMounted(() => {
  const firstOpen = localStorage.getItem('dc_xueban_first_open')
  if (!firstOpen) {
    showPopup.value = true
  }
})

const onPopupClose = () => {
  showPopup.value = false
  localStorage.setItem('dc_xueban_first_open', '1')
}
</script>

<style>
#app-root {
  min-height: 100vh;
  min-height: 100dvh;
}
</style>