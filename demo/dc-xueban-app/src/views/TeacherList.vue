<template>
  <div>
    <NavBar title="找老师" />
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

      <div class="teacher-grid">
        <div class="card teacher-card" v-for="t in filteredTeachers" :key="t.id">
          <div class="teacher-header">
            <div class="teacher-avatar">{{ t.name }}</div>
            <div class="teacher-info">
              <div class="teacher-name">{{ t.name }}老师</div>
              <div class="teacher-school">{{ t.school }} · {{ t.major }}</div>
            </div>
            <div class="code-tag">{{ t.code }}</div>
          </div>
          <div class="teacher-tags">
            <span class="tag" v-for="s in t.subjects" :key="s">{{ s }}</span>
          </div>
          <div class="teacher-grades">擅长学段：{{ t.grades }}</div>
        </div>
      </div>

      <div class="empty-state" v-if="filteredTeachers.length === 0">
        <div class="empty-text">暂无匹配的教员</div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { teachers } from '../mock/data.js'
import NavBar from '../components/NavBar.vue'

const subjectFilter = ref('全部')
const gradeFilter = ref('全部')

const subjectOptions = ['全部', '语文', '数学', '英语', '物理', '化学', '钢琴', '美术']
const gradeOptions = ['全部', '小学', '初中', '高中']

const filteredTeachers = computed(() => {
  return teachers.filter(t => {
    const matchSubject = subjectFilter.value === '全部' || t.subjects.includes(subjectFilter.value)
    const matchGrade = gradeFilter.value === '全部' || t.grades.includes(gradeFilter.value)
    return matchSubject && matchGrade
  })
})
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

.teacher-card {
  padding: 18px;
}

.teacher-header {
  display: flex;
  align-items: center;
  margin-bottom: 12px;
}

.teacher-avatar {
  width: 44px;
  height: 44px;
  border-radius: 50%;
  background: var(--primary-light);
  color: var(--primary);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  font-weight: 700;
  flex-shrink: 0;
}

.teacher-info {
  flex: 1;
  margin-left: 12px;
  min-width: 0;
}

.teacher-name {
  font-size: 16px;
  font-weight: 700;
  color: var(--text-primary);
}

.teacher-school {
  font-size: 12px;
  color: var(--text-hint);
  margin-top: 2px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.teacher-tags {
  margin-bottom: 8px;
}

.teacher-grades {
  font-size: 12px;
  color: var(--text-hint);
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
  .teacher-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 14px;
  }

  .teacher-card {
    margin-bottom: 0;
  }
}

@media (min-width: 1024px) {
  .teacher-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}
</style>