<template>
  <div>
    <NavBar title="发布家教需求" />
    <div class="container-no-nav">
      <div class="form-card card">
        <div class="form-group">
          <div class="form-label">孩子学段</div>
          <div class="tag-list">
            <div
              class="tag-item"
              :class="{ 'tag-active': gradeIdx === i }"
              v-for="(g, i) in gradeOptions"
              :key="g"
              @click="gradeIdx = i"
            >{{ g }}</div>
          </div>
        </div>

        <div class="form-group">
          <div class="form-label">辅导科目</div>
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

        <div class="form-group">
          <div class="form-label">家长住址到中大南校区通勤时间</div>
          <input class="form-input" placeholder="如：地铁30分钟" />
        </div>

        <div class="form-group">
          <div class="form-label">家长联系方式</div>
          <input class="form-input" type="tel" placeholder="请输入手机号（仅展示脱敏信息）" />
        </div>

        <div class="form-group">
          <div class="form-label">需求备注</div>
          <textarea class="form-textarea" placeholder="请描述具体需求，如上课频率、时间偏好等"></textarea>
        </div>
      </div>

      <button class="form-btn-primary" @click="handleSubmit">提交需求</button>

      <div class="form-tip" v-if="submitted">
        需求已提交！系统将生成家长对接编码（P开头），教员通过编码联系您
      </div>
      <div class="form-tip" v-else>
        提交后系统将生成家长对接编码（P开头），教员通过编码联系您
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import NavBar from '../components/NavBar.vue'
import { showToast } from '../utils/toast.js'

const gradeIdx = ref(-1)
const subjectIdx = ref(-1)
const submitted = ref(false)

const gradeOptions = ['幼儿园', '小学', '初中', '高中', '成人']
const subjectOptions = ['语文', '数学', '英语', '物理', '化学', '生物', '钢琴', '美术']

const handleSubmit = () => {
  submitted.value = true
  showToast('需求已提交')
}
</script>

<style scoped>
@import '../assets/styles/form.css';
</style>