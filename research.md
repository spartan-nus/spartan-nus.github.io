---
layout: default
title: Research Efforts
permalink: /research/
---

<div class="page-header">
  <h1>Research Projects</h1>
</div>

<div class="card-grid">
{% for project in site.data.research %}
  <div class="card" markdown="1">

### {{ project.title }}

{{ project.description }}

[Learn more →]({{ project.link }}){:.learn-more}

  </div>
{% endfor %}
</div>

