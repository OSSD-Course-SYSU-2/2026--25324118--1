<template>
  <div class="container">
    <div class="header">
      <div class="header-title">DC学伴</div>
      <div class="header-sub">大学生家教 · 编码对接 · 安全透明</div>
    </div>

    <div class="entry-grid">
      <div class="entry-card" @click="$router.push('/teacher')">
        <div class="entry-icon-wrap" style="background:var(--primary-light);">
          <div class="entry-icon-text" style="color:var(--primary);">师</div>
        </div>
        <div class="entry-info">
          <div class="entry-name">找老师</div>
          <div class="entry-desc">家长筛选优质大学生教员</div>
        </div>
        <div class="entry-arrow">›</div>
      </div>

      <div class="entry-card" @click="$router.push('/parent')">
        <div class="entry-icon-wrap" style="background:var(--blue-light);">
          <div class="entry-icon-text" style="color:var(--blue);">需</div>
        </div>
        <div class="entry-info">
          <div class="entry-name">发布家教需求</div>
          <div class="entry-desc">家长一键发布辅导需求</div>
        </div>
        <div class="entry-arrow">›</div>
      </div>

      <div class="entry-card" @click="$router.push('/student')">
        <div class="entry-icon-wrap" style="background:var(--orange-light);">
          <div class="entry-icon-text" style="color:var(--orange);">单</div>
        </div>
        <div class="entry-info">
          <div class="entry-name">大学生找单</div>
          <div class="entry-desc">教员反向筛选家长需求</div>
        </div>
        <div class="entry-arrow">›</div>
      </div>
    </div>

    <BottomNav active="home" />
  </div>
</template>

<script setup>
import BottomNav from '../components/BottomNav.vue'
</script>

<style scoped>
.header {
  text-align: center;
  padding: 36px 0 24px;
}

.header-title {
  font-size: 28px;
  font-weight: 800;
  color: var(--primary);
  letter-spacing: 2px;
}

.header-sub {
  font-size: 12px;
  color: var(--text-hint);
  margin-top: 8px;
}

.entry-grid {
  margin-top: 12px;
}

.entry-card {
  display: flex;
  align-items: center;
  background: #fff;
  border-radius: var(--radius-lg);
  padding: 22px 18px;
  margin-bottom: 14px;
  box-shadow: var(--shadow);
  cursor: pointer;
  transition: transform 0.15s;
  -webkit-user-select: none;
  user-select: none;
}

.entry-card:active {
  transform: scale(0.98);
}

.entry-icon-wrap {
  width: 48px;
  height: 48px;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.entry-icon-text {
  font-size: 22px;
  font-weight: 800;
}

.entry-info {
  flex: 1;
  margin-left: 14px;
}

.entry-name {
  font-size: 16px;
  font-weight: 700;
  color: var(--text-primary);
}

.entry-desc {
  font-size: 12px;
  color: var(--text-hint);
  margin-top: 4px;
}

.entry-arrow {
  color: #ccc;
  font-size: 20px;
  font-weight: 300;
}

@media (min-width: 768px) {
  .entry-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 16px;
  }

  .entry-card {
    flex-direction: column;
    text-align: center;
    padding: 32px 20px;
    margin-bottom: 0;
  }

  .entry-info {
    margin-left: 0;
    margin-top: 16px;
  }

  .entry-arrow {
    display: none;
  }

  .entry-icon-wrap {
    width: 64px;
    height: 64px;
    border-radius: 18px;
  }

  .entry-icon-text {
    font-size: 28px;
  }

  .entry-name {
    font-size: 18px;
  }

  .entry-desc {
    font-size: 13px;
  }
}
</style>