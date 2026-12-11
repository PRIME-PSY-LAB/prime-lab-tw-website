---
lang: ja
translation_key: home
permalink: /ja/
seo_description: "東呉大学心理学科の PRIME Lab。Yen-Ju Chen のもと、心理物理実験、計算モデリング、機械学習を用いて視覚知覚と時間情報処理を研究しています。"
seo_title: "PRIME Lab | 東呉大学心理学科・知覚表現と情報モデリング"
---

# PRIME Lab について

**PRIME Lab（知覚表現・情報モデリング研究室）**は、台北の[東呉大学心理学科](https://web-ch.scu.edu.tw/psy/)に所属し、[Yen-Ju Chen]({{ '/ja/members/yen-ju-chen/' | relative_url }})が主宰しています。中国語の正式名称は「知覺表徵與資訊建模實驗室」、旧称は「知覺表徵與建模實驗室」です。


**知覚表現・情報モデリング研究室（PRIME Lab）**は、**視覚知覚と時間処理**を中心に研究しています。主な関心は次の通りです。

- 知覚心理学と視覚科学
- 視覚情報の時間的組織化と分割
- 知覚の数理・計算モデル
- 人間視覚の深層学習・機械学習モデル

私たちは、**行動実験**、**計算モデリング**、**機械学習に基づく image-computable models** を組み合わせ、脳が時間の中で運動、構造、物体をどのように追跡し、安定した表現へ変換するのかを調べています。

研究室については、以下のページから確認できます。

- [研究テーマ]({{ "/ja/research/" | relative_url }}) - 主な研究方向と研究環境。
- [研究業績]({{ "/ja/publication/" | relative_url }}) - 論文、学会発表、プレプリント。
- [メンバー]({{ "/ja/team/" | relative_url }}) - 研究室メンバーと共同研究者。
- [ブログ]({{ "/ja/blog/" | relative_url }}) - 研究の節目と研究室ニュース。
- [活動記録]({{ "/ja/activity/" | relative_url }}) - 学術活動、講演、写真アーカイブ。
- [お問い合わせ]({{ "/ja/contact/" | relative_url }}) - 訪問、共同研究、参加に関する連絡先。

## 研究参加・共同研究

東呉大学および他大学の学部生・修士課程学生、他大学の博士課程学生、博士研究員からのご相談を歓迎します。共同研究のご相談も受け付けています。参加方法や受け入れの機会は個別に確認します。特定の募集枠を告知するものではありません。

[prime.lab.tw@gmail.com](mailto:prime.lab.tw@gmail.com) まで、簡単な自己紹介、所属・現在の立場、研究関心、ご相談の目的をお送りください。履歴書やポートフォリオの添付は任意です。[連絡先・訪問予約]({{ '/ja/contact/' | relative_url }})。

{% include section.html %}

## ハイライト

{% assign highlight_posts = site.posts | data_filter: "lang == 'ja'" | sort: "date" | reverse %}

{% if highlight_posts.size > 0 %}

<div class="highlight-grid">
  {% for post in highlight_posts %}
    {% if post.highlight %}
    <article class="highlight-card">
      <a href="{{ post.url | relative_url }}" class="highlight-image-link" aria-label="{{ post.title | xml_escape }}">
        {% if post.image %}
          <img src="{{ post.image | relative_url }}" class="highlight-image" alt="{{ post.title | xml_escape }}" loading="lazy" decoding="async">
        {% else %}
          <div class="highlight-image placeholder"></div>
        {% endif %}
      </a>

      <div class="highlight-content">
        <h3 class="highlight-title">
          <a href="{{ post.url | relative_url }}">{{ post.title }}</a>
        </h3>

        <div class="highlight-meta">
          <span>{{ post.author }}</span>
          <span>{{ post.date | date: "%Y-%m-%d" }}</span>
        </div>

        {% if post.tags %}
        <div class="highlight-tags">
          {% for tag in post.tags %}
            <span class="tag">{{ tag }}</span>
          {% endfor %}
        </div>
        {% endif %}
      </div>
    </article>
    {% endif %}
  {% endfor %}
</div>

{% else %}
_現在、日本語のハイライト記事はありません。_
{% endif %}

{% include section.html %}

## 最新ニュース

研究室からの最近の更新です。

{% assign news_posts = site.posts | data_filter: "lang == 'ja'" | sort: "date" | reverse %}

<div class="news-list-container">
  <ul class="news-list">
    {% for post in news_posts %}
    <li class="news-item">
      <a href="{{ post.url | relative_url }}" class="news-main">
        <span class="news-title">{{ post.title }}</span>
      </a>
      <div class="news-meta">
        <span class="news-author">
          {{ post.author | default: site.title }}
        </span>
        <span class="news-date">
          {{ post.date | date: "%Y-%m-%d" }}
        </span>
      </div>
    </li>
    {% endfor %}
  </ul>
</div>
