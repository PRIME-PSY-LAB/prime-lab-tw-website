---
title: 活動
lang: zh
translation_key: activity
permalink: /zh/activity/
nav:
  order: 5
  tooltip: 研究、教學與實驗室相簿
seo_description: "查看 PRIME Lab 的學術會議、受邀演講、研究交流與實驗室生活照片，搭配活動說明與相關文章。"
---

# {% include icon.html icon="fa-solid fa-soccer-ball" %} 活動

<div class="activity-page-grid">

  {% include activity_album.html
      data=site.data.activity.research
      title="研究與教學"
      id="research-album"
  %}

  {% include activity_album.html
      data=site.data.activity.life
      title="生活與活動"
      id="life-album"
  %}

</div>
