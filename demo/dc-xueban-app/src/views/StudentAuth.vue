<template>
  <div>
    <NavBar title="大学生认证" />
    <div class="container-no-nav">
      <div class="form-card card">
        <div class="form-group">
          <div class="form-label">所在学校</div>
          <input class="form-input" placeholder="如：中山大学" />
        </div>

        <div class="form-group">
          <div class="form-label">所学专业</div>
          <input class="form-input" placeholder="如：数学与应用数学" />
        </div>

        <div class="form-group">
          <div class="form-label">联系方式</div>
          <input class="form-input" type="tel" placeholder="请输入手机号（仅展示脱敏信息）" />
        </div>

        <div class="form-group">
          <div class="form-label">学生证上传</div>
          <div class="upload-area">
            <div class="upload-placeholder">+</div>
            <div class="upload-text">点击上传学生证照片</div>
          </div>
        </div>

        <div class="form-group">
          <div class="form-label">擅长科目</div>
          <div class="tag-list">
            <div
              class="tag-item"
              :class="{ 'tag-active': subjectIdx === i }"
              v-for="(s, i) in subjectOptions"
              :key="s"
              @click="subjectIdx = i"
            >{{ s }}</div>
          </div>
        </div>
      </div>

      <button class="form-btn-primary" @click="handleSubmit">提交认证</button>

      <div class="form-tip" v-if="submitted">
        认证已提交！通过后将生成教员对接编码（T开头），家长可通过编码联系您
      </div>
      <div class="form-tip" v-else>
        认证通过后将生成教员对接编码（T开头），家长可通过编码联系您
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import NavBar from '../components/NavBar.vue'
import { showToast } from '../utils/toast.js'

const subjectIdx = ref(-1)
const submitted = ref(false)

const subjectOptions = ['语文', '数学', '英语', '物理', '化学', '生物', '钢琴', '美术']

const handleSubmit = () => {
  submitted.value = true
  showToast('认证已提交')
}
</script>

<style scoped>
@import '../assets/styles/form.css';

.upload-area {
  background: #f5f5f5;
  border-radius: var(--radius);
  padding: 28px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  cursor: pointer;
}

.upload-placeholder {
  width: 48px;
  height: 48px;
  border: 2px dashed #ccc;
  border-radius: var(--radius);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 28px;
  color: #ccc;
}

.upload-text {
  font-size: 12px;
  color: var(--text-hint);
  margin-top: 8px;
}
</style>