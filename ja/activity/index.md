---
title: 活動
lang: ja
translation_key: activity
permalink: /ja/activity/
nav:
  order: 5
  tooltip: 研究、教育、研究室アルバム
seo_description: "PRIME Lab の学会参加、招待講演、研究交流、研究室生活の写真を、説明と関連記事とともにご紹介します。"
---

# {% include icon.html icon="fa-solid fa-soccer-ball" %} 活動

<div class="activity-page-grid">

  {% include activity_album.html
      data=site.data.activity.research
      title="研究と教育"
      id="research-album"
  %}

  {% include activity_album.html
      data=site.data.activity.life
      title="生活と活動"
      id="life-album"
  %}

</div>
