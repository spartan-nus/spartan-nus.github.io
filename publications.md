---
layout: default
title: Publications
permalink: /publications/
---

<div class="page-header">
  <h1>Publications</h1>
</div>

<div class="publications-list">
{% for pub in site.data.publications %}
  <div class="pub-entry">
    <span class="pub-venue">[{{ pub.venue }}]</span>
    <div class="pub-body">
      <div class="pub-title">
        {% if pub.link and pub.link != "" %}<a href="{{ pub.link }}" target="_blank">{{ pub.title }}</a>{% else %}{{ pub.title }}{% endif %}
      </div>
      <div class="pub-authors">{{ pub.authors }}</div>
      <div class="pub-where">{{ pub.where }}</div>
      {% if pub.note and pub.note != "" %}<div class="pub-note">{{ pub.note }}</div>{% endif %}
    </div>
  </div>
{% endfor %}
</div>

