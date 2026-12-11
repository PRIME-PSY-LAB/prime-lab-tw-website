---
layout: project
title: 身体疾患と精神疾患の併存ネットワーク
lang: ja
translation_key: comorbidity-network
permalink: /ja/research/comorbidity-network/
image: /images/optimized/Research_Intro_image/comorbidity-network/IMG1.webp
tags:
  - データマイニング
  - 疾患ネットワーク
  - 高齢化
seo_description: "身体疾患と精神疾患の併存ネットワークに重み付き交互最小二乗法を適用した研究。IEEE MDM 2019 の発表論文と手法を紹介します。"
research_status: "発表済み学会研究：IEEE MDM 2019 の会議論文に基づきます。以下の臨床応用は可能性の検討であり、診断ツールとして検証されたものではありません。"
research_sources:
  - label: "IEEE MDM (2019)"
    url: https://doi.org/10.1109/MDM.2019.00112
---

疾患がどのように同時に生じるのかを理解することは、共有された生物学的機構、生活習慣リスク、医療経路を明らかにする手がかりになります。本プロジェクトでは、**人口レベルの併存疾患パターン**を検討し、大規模健康記録データから疾患関係を再構成・分析するために **Weighted Alternating Least Squares (WALS)** を導入しました。

---

## 概要

併存疾患とは、同じ個人に二つ以上の疾患が同時に存在することです。身体疾患と精神疾患の両方で広く見られます。本プロジェクトでは、疾患を孤立した出来事として扱うのではなく、次のような**ネットワーク表現**を構築します。

- **ノード** = 疾患
- **エッジ** = 統計的な併存強度
- **重み** = 補正された同時発生リスク

目的は、疾患間相互作用の**隠れた構造**を捉え、予測、予防、個別化された健康管理を支援することです。

### 研究目的

- 疾患がどのように群化するかを体系的に同定する。
- 精神疾患と身体疾患の結びつきを理解する。
- 同時発生強度をより頑健に計算する方法を開発する。
- 医療意思決定支援のための分析フレームワークを提供する。

---

## 方法

### 1. データソース

国規模の健康保険・医療データベース記録を使用し、診断履歴、人口統計情報、疾患カテゴリ、時間的な同時発生頻度を分析しました。

### 2. 前処理

- ICD codes を臨床的に意味のある疾患カテゴリへ分類する。
- 人口レベルの共診断行列を計算する。
- 頻度しきい値でノイズを低減する。
- 高頻度疾患による偏りを抑えるため正規化を行う。

### 3. WALS（Weighted Alternating Least Squares）

WALS は、併存行列を分解し、希薄な同時発生に由来するランダムノイズを低減し、疾患関係を表す低次元 embedding を学習し、**ノイズの少ない安定した併存ネットワーク**を再構成するための方法です。

---

## 結果

主な結果は次の通りです。

### 疾患クラスターの構造

精神疾患は、代謝、心血管、炎症関連の慢性身体疾患と強く結びつき、共有された機構や生活習慣要因の存在を示唆しました。

### WALS による隠れた構造の抽出

WALS は、偶然の同時発生によるノイズを抑えながら、弱いが意味のある相関を強調しました。

### 潜在的な臨床応用

- 高リスクの併存経路の同定
- 早期診断と統合的ケアの支援
- 共通病因機構の理解

---

## 図

![併存ネットワーク図]({{ "/images/optimized/Research_Intro_image/comorbidity-network/IMG1.webp" | relative_url }})

*図。（a）研究ワークフロー（データ → 行列 → embedding → ネットワーク）。（b）概念的な併存ネットワーク。（c）簡略化された WALS 処理パイプライン。*

---

## 関連発表

- **Wang, S.-T., Chen, Y.-J., Xu, Y.-D., Ting, T.-T., & Chan, T.-C. (2019).**  
  *Application of Weighted Alternating Least Squares on Constructing the Disease Networks in the Heterogeneous Process of Aging.*  
  IEEE Mobile Data Management (MDM).  
  DOI: [10.1109/MDM.2019.00112](https://doi.org/10.1109/MDM.2019.00112)
