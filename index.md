---
layout: default
title: About
---

<section class="home-hero">
  <div class="home-hero-text">
    <p class="hero-eyebrow">SPARTAN @ NUS</p>
    <h1>Strategic Platform for Autonomous Resilient and Trusted Agents</h1>
    <div class="button-row">
      <a class="button button-primary" href="https://www.youtube.com/watch?v=o8B6q8FNC70" target="_blank" rel="noopener">Watch video</a>
      <a class="button" href="/publications/">Publications</a>
    </div>
  </div>
  <figure class="home-hero-photo">
    <img src="/assets/images/center_photo_2025_may_1200.jpg" alt="SPARTAN Team Photo" width="1200" height="900" fetchpriority="high">
  </figure>
</section>

<section class="home-section">
  <h2>Featured</h2>
  <div class="highlight-grid">
  {% for item in site.data.highlights %}
    <a class="highlight-card" href="{{ item.link }}" target="_blank" rel="noopener">
      <div class="highlight-image"><img src="{{ item.image }}" alt="" width="800" height="450" loading="lazy" decoding="async"></div>
      <div class="highlight-body">
        <h3>{{ item.title }}</h3>
        {% if item.subtitle and item.subtitle != "" %}<p>{{ item.subtitle }}</p>{% endif %}
      </div>
    </a>
  {% endfor %}
  </div>
</section>

<section class="home-section home-about" markdown="1">

## SPARTAN effort in Agentic AI

We are the Strategic Platform for Autonomous Resilient and Trusted Agents @ NUS (SPARTAN) led by Prof. [Abhik Roychoudhury](https://abhikrc.com/). In our research, we strive to enable secure and trustworthy systems using powerful agentic AI approaches. In line with this, we focus on program analysis approaches, including our strengths in [Automated Program Repair](https://nus-apr.github.io), [Fuzzing](https://nus-tss.github.io/fuzzing/) and Symbolic Execution. These analysis capabilities are added with agents to create more effective agents such as [AutoCodeRover](https://autocoderover.dev). The research on trusted agents, with trust being engendered by analysis techniques, contributes to the themes of autocoding as well as AI Safety ([WATCH VIDEO](https://www.youtube.com/watch?v=o8B6q8FNC70))

<p class="contact-line"><strong>Admin Manager:</strong> Vivien Hao, <a href="mailto:vivien@nus.edu.sg">vivien@nus.edu.sg</a></p>

</section>

<section class="home-section">
  <div class="section-head">
    <h2>Recent News</h2>
    <a href="/news/">News &amp; Events →</a>
  </div>
  <div class="news-list">
  {% for item in site.data.news limit: 3 %}
    <article class="news-item">
      <p class="card-meta">{{ item.date }}</p>
      <h3>{% if item.link and item.link != "" %}<a href="{{ item.link }}">{{ item.title }}</a>{% else %}{{ item.title }}{% endif %}</h3>
      <p>{{ item.description | truncatewords: 22 }}</p>
    </article>
  {% endfor %}
  </div>
</section>
