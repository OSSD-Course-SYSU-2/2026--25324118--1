<template>
  <div class="container">
    <div class="profile-header">
      <div class="profile-avatar">我</div>
      <div class="profile-text">
        <div class="profile-name">用户</div>
        <div class="profile-desc">选择您的身份进入</div>
      </div>
    </div>

    <div class="section-title">身份入口</div>

    <div class="identity-grid">
      <div class="card identity-card" @click="$router.push('/student-auth')">
        <div class="identity-icon" style="background:var(--primary-light);">
          <div class="identity-icon-text" style="color:var(--primary);">学</div>
        </div>
        <div class="identity-info">
          <div class="identity-name">大学生认证</div>
          <div class="identity-desc">认证后可浏览家长需求、接单授课</div>
        </div>
        <div class="identity-arrow">›</div>
      </div>

      <div class="card identity-card" @click="$router.push('/parent')">
        <div class="identity-icon" style="background:var(--blue-light);">
          <div class="identity-icon-text" style="color:var(--blue);">家</div>
        </div>
        <div class="identity-info">
          <div class="identity-name">家长入口</div>
          <div class="identity-desc">无需认证，可直接发布家教需求、浏览教员</div>
        </div>
        <div class="identity-arrow">›</div>
      </div>
    </div>

    <div class="section-title" style="margin-top:28px;">平台规则</div>

    <div class="card rule-card">
      <div class="rule-item" v-for="r in rules" :key="r">
        <div class="rule-dot"></div>
        <div class="rule-text">{{ r }}</div>
      </div>
    </div>

    <BottomNav active="mine" />
  </div>
</template>

<script setup>
import BottomNav from '../components/BottomNav.vue'

const rules = [
  '平台无任何报名费/信息费',
  '仅前三节课收取少量佣金用于风控审核',
  '后期零抽成，教员收入全额归己',
  '编码对接制度，保护双方隐私与安全'
]
</script>

<style scoped>
.profile-header {
  display: flex;
  align-items: center;
  padding: 24px 0;
}

.profile-avatar {
  width: 56px;
  height: 56px;
  border-radius: 50%;
  background: var(--primary-light);
  color: var(--primary);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22px;
  font-weight: 700;
  flex-shrink: 0;
}

.profile-text {
  margin-left: 14px;
}

.profile-name {
  font-size: 18px;
  font-weight: 700;
  color: var(--text-primary);
}

.profile-desc {
  font-size: 12px;
  color: var(--text-hint);
  margin-top: 4px;
}

.identity-card {
  display: flex;
  align-items: center;
  padding: 22px 18px;
  cursor: pointer;
  transition: transform 0.15s;
  -webkit-user-select: none;
  user-select: none;
}

.identity-card:active {
  transform: scale(0.98);
}

.identity-icon {
  width: 44px;
  height: 44px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.identity-icon-text {
  font-size: 20px;
  font-weight: 800;
}

.identity-info {
  flex: 1;
  margin-left: 14px;
}

.identity-name {
  font-size: 16px;
  font-weight: 700;
  color: var(--text-primary);
}

.identity-desc {
  font-size: 12px;
  color: var(--text-hint);
  margin-top: 4px;
}

.identity-arrow {
  color: #ccc;
  font-size: 20px;
  font-weight: 300;
}

.rule-card {
  padding: 18px;
}

.rule-item {
  display: flex;
  align-items: flex-start;
  margin-bottom: 14px;
}

.rule-item:last-child {
  margin-bottom: 0;
}

.rule-dot {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background: var(--primary);
  margin-top: 7px;
  margin-right: 10px;
  flex-shrink: 0;
}

.rule-text {
  font-size: 13px;
  color: var(--text-secondary);
  line-height: 1.6;
}

@media (min-width: 768px) {
  .identity-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 14px;
  }

  .identity-card {
    flex-direction: column;
    text-align: center;
    padding: 28px 20px;
  }

  .identity-info {
    margin-left: 0;
    margin-top: 14px;
  }

  .identity-arrow {
    display: none;
  }
}
</style>