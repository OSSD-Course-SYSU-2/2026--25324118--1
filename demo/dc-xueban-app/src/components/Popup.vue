<template>
  <div class="popup-mask" @click.self="$emit('close')">
    <div class="popup-box">
      <div class="popup-title">DC学伴平台须知</div>
      <div class="popup-content">
        <div class="popup-item" v-for="item in rules" :key="item">
          <div class="popup-dot"></div>
          <div class="popup-text">{{ item }}</div>
        </div>
      </div>
      <div class="popup-btn" @click="$emit('close')">我已了解</div>
    </div>
  </div>
</template>

<script setup>
defineEmits(['close'])

const rules = [
  '平台无任何报名费 / 信息费',
  '仅前三节课收取少量佣金用于风控审核',
  '后期零抽成，教员收入全额归己',
  '平台采用编码对接制度，保护双方安全'
]
</script>

<style scoped>
.popup-mask {
  position: fixed;
  inset: 0;
  background: rgba(0,0,0,0.5);
  z-index: 9999;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 24px;
}

.popup-box {
  width: 100%;
  max-width: 360px;
  background: #fff;
  border-radius: 20px;
  padding: 32px 28px;
}

.popup-title {
  font-size: 18px;
  font-weight: 700;
  color: var(--primary);
  text-align: center;
  margin-bottom: 24px;
}

.popup-content {
  margin-bottom: 28px;
}

.popup-item {
  display: flex;
  align-items: flex-start;
  margin-bottom: 16px;
}

.popup-item:last-child {
  margin-bottom: 0;
}

.popup-dot {
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: var(--primary);
  margin-top: 7px;
  margin-right: 10px;
  flex-shrink: 0;
}

.popup-text {
  font-size: 14px;
  color: var(--text-primary);
  line-height: 1.6;
}

.popup-btn {
  background: var(--primary);
  color: #fff;
  text-align: center;
  padding: 13px 0;
  border-radius: var(--radius);
  font-size: 15px;
  font-weight: 600;
  cursor: pointer;
}
</style>