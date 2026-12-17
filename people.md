---
layout: default
title: People
permalink: /people/
---

<div class="page-header">
  <h1>People</h1>
</div>

{% assign sections = "pi,collaborators,team,alumni" | split: "," %}
{% assign titles = "Principal Investigators & Professors,Collaborators,PhD Students & Postdoctoral Researchers,Graduating & Alumni" | split: "," %}

{% for section in sections %}
<h2{% if forloop.first %} style="margin-top: 0"{% endif %}>{{ titles[forloop.index0] }}</h2>

<div class="card-grid people-grid">
{% for person in site.data.people[section] %}
  <div class="card people-card">
    {% if person.image and person.image != "" %}
    <img src="{{ person.image }}" alt="{{ person.name }}" class="people-photo" width="112" height="112" loading="lazy" decoding="async">
    {% elsif person.initials and person.initials != "" %}
    <div class="people-photo people-initials">{{ person.initials }}</div>
    {% endif %}
    <h3><a href="{{ person.homepage }}">{{ person.name }}</a></h3>
    <p class="people-role">{{ person.role }}</p>
  </div>
{% endfor %}
</div>
{% endfor %}

