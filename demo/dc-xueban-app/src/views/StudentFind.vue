<template>
  <div>
    <NavBar title="大学生找单" />
    <div class="container-no-nav">
      <div class="filter-bar">
        <div class="filter-section">
          <div class="filter-label">学科</div>
          <div class="filter-list">
            <div
              class="filter-btn"
              :class="{ active: subjectFilter === s }"
              v-for="s in subjectOptions"
              :key="s"
              @click="subjectFilter = s"
            >{{ s }}</div>
          </div>
        </div>
        <div class="filter-section">
          <div class="filter-label">学段</div>
          <div class="filter-list">
            <div
              class="filter-btn"
              :class="{ active: gradeFilter === g }"
              v-for="g in gradeOptions"
              :key="g"
              @click="gradeFilter = g"
            >{{ g }}</div>
          </div>
        </div>
      </div>

      <div class="demand-grid">
        <div class="card demand-card" v-for="d in filteredDemands" :key="d.id">
          <div class="demand-header">
            <div class="demand-name">{{ d.parentName }}家长</div>
            <div class="code-tag">{{ d.code }}</div>
          </div>
          <div class="demand-info">
            <div class="demand-row">
              <span class="tag">{{ d.grade }}</span>
              <span class="tag" v-for="s in d.subjects" :key="s">{{ s }}</span>
            </div>
            <div class="demand-commute">通勤时长：{{ d.commute }}</div>
            <div class="demand-desc">{{ d.desc }}</div>
          </div>
          <div class="demand-action">
            <div class="btn-sm" @click="grabOrder(d)">接单</div>
          </div>
        </div>
      </div>

      <div class="empty-state" v-if="filteredDemands.length === 0">
        <div class="empty-text">暂无匹配的需求</div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { demands } from '../mock/data.js'
import NavBar from '../components/NavBar.vue'
import { showToast } from '../utils/toast.js'

const subjectFilter = ref('全部')
const gradeFilter = ref('全部')

const subjectOptions = ['全部', '数学', '英语', '语文', '物理', '化学']
const gradeOptions = ['全部', '小学', '初中', '高中']

const filteredDemands = computed(() => {
  return demands.filter(d => {
    const matchSubject = subjectFilter.value === '全部' || d.subjects.includes(subjectFilter.value)
    const matchGrade = gradeFilter.value === '全部' || d.grade === gradeFilter.value
    return matchSubject && matchGrade
  })
})

const grabOrder = (d) => {
  showToast('已接单：' + d.parentName + '家长的需求')
}
</script>

<style scoped>
.filter-bar {
  background: #fff;
  border-radius: var(--radius-lg);
  padding: 16px;
  margin-bottom: 16px;
  box-shadow: var(--shadow);
}

.filter-section {
  margin-bottom: 10px;
}

.filter-section:last-child {
  margin-bottom: 0;
}

.filter-label {
  font-size: 13px;
  color: var(--text-hint);
  margin-bottom: 8px;
}

.filter-list {
  display: flex;
  flex-wrap: wrap;
}

.demand-card {
  padding: 18px;
}

.demand-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
}

.demand-name {
  font-size: 16px;
  font-weight: 700;
  color: var(--text-primary);
}

.demand-info {
  margin-bottom: 12px;
}

.demand-row {
  margin-bottom: 8px;
}

.demand-commute {
  font-size: 12px;
  color: var(--text-secondary);
  margin-bottom: 6px;
}

.demand-desc {
  font-size: 13px;
  color: var(--text-hint);
  line-height: 1.5;
}

.demand-action {
  display: flex;
  justify-content: flex-end;
}

.btn-sm {
  background: var(--primary);
  color: #fff;
  font-size: 13px;
  padding: 6px 24px;
  border-radius: 20px;
  font-weight: 600;
  cursor: pointer;
  -webkit-user-select: none;
  user-select: none;
}

.btn-sm:active {
  background: var(--primary-dark);
}

.empty-state {
  text-align: center;
  padding: 60px 0;
}

.empty-text {
  font-size: 14px;
  color: var(--text-hint);
}

@media (min-width: 768px) {
  .demand-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 14px;
  }

  .demand-card {
    margin-bottom: 0;
  }
}

@media (min-width: 1024px) {
  .demand-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}
</style>