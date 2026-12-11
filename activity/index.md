---
title: Activity
lang: en
translation_key: activity
nav:
  order: 5
  tooltip: lab research, activity gallery
permalink: /activity/
seo_description: "View PRIME Lab photos from academic conferences, invited talks, research exchanges, and lab life, with captions and related articles."
---

# {% include icon.html icon="fa-solid fa-soccer-ball" %}Activity

<div class="activity-page-grid">

  {% include activity_album.html 
      data=site.data.activity.research 
      title="Research & Teaching"
      id="research-album" 
  %}

  {% include activity_album.html 
      data=site.data.activity.life 
      title="Life & Fun"
      id="life-album" 
  %}

</div>
