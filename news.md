---
layout: default
title: News & Events
permalink: /news/
---

<div class="page-header">
  <h1>News &amp; Events</h1>
</div>

<h2 style="margin-top: 0">Events</h2>

<div class="card-grid">
{% for event in site.data.events %}
  <div class="card">
    <div class="card-meta">{{ event.date }}</div>
    <h3>{{ event.title }}</h3>
    <p>{{ event.description }}</p>
    {% if event.link and event.link != "" %}
    <a href="{{ event.link }}" class="learn-more">Learn more →</a>
    {% endif %}
  </div>
{% endfor %}
</div>

<h2>Recent News</h2>

<div class="card-grid">
{% for item in site.data.news %}
  <div class="card">
    <div class="card-meta">{{ item.date }}</div>
    <h3>{{ item.title }}</h3>
    <p>{{ item.description }}</p>
    {% if item.link and item.link != "" %}
    <a href="{{ item.link }}" class="learn-more">Learn more →</a>
    {% endif %}
  </div>
{% endfor %}
</div>

