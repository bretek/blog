---
title: "This Blog: Hugo SSG"
date: 2027-01-01
draft: true
toc: false
images:
tags:
  - hugo
  - web
---

This site is built with Hugo, a Static Site Generator (SSG). I'll explain why I chose it, what it is and some of the interesting setup I've done for the project.

### Hugo

An SSG uses templates and data to generate plain HTML / CSS / JS files. This makes it easy to write articles and add content without worrying about repetitive styling and HTML boilerplate, while still resulting in a lightweight website that doesn't need a backend. For a blog like this, that is perfect. I've chosen [Hugo](https://gohugo.io/) as it has all the features I need and is well documented. Other tools like [Astro](https://astro.build/) or [Gatsby](https://www.gatsbyjs.com/) exist, but Hugo seemed the simplest for my use case and has some nice themes I liked the look of.

In Hugo articles are written as markdown files, with some frontmatter for data like tags and authored date. I manage the md files with git, which is intuitive as it fits into my normal development workflow. I've also automated some CI tests and deployment, which I'll get to later.

Hugo supports themes, which are templates that take a set of parameters for customisation. Many themes already exist, so I could skip a lot of work and use one someone has already written. I chose [hello-friend-ng](https://github.com/rhazdon/hugo-theme-hello-friend-ng). I've forked it [here](...) to make some tweaks beyond the supported parameters. I've updated the code syntax highlighting and made some tweaks so it works with newer versions of Hugo. The code ... (prism, js etc.). The tweaks required to work with my pinned version 0.170.0 were (...).

The theme doesn't have much documentation, so working out what options exist and how to set them took some work, searching through the source. Parameters get set in `hugo.toml`.
```toml
[params]
  dateform = "Jan 2, 2006"
  dateformShort   = "Jan 2"
  dateformNum     = "2006-01-02"
  dateformNumTime = "2006-01-02 15:04"

  homeSubtitle = "Contact Me"

  disableReadOtherPosts = false
  enableSharingButtons = true
  enableThemeToggle = true

  description = "My new homepage or blog"
  keywords = "homepage, blog"
  images = [""]

  [params.author]
    name = "Joseph Madden"

  [params.footer]
    trademark = "2026"
    author = true
    copyright = true
    rss = true

[languages]
  #...
  #...
  #...

  # Social icons
  [[params.social]]
    name = "email"
    url  = "mailto:..."

  [[params.social]]
    name = "github"
    url  = "https://github.com/..."

  [[params.social]]
    name = "linkedin"
    url  = "https://www.linkedin.com/in/..."
```

The main configuration options that weren't obvious are  `disableReadOtherPosts`, `enabledSharingButtons` and `enabledThemeToggle`.

### Infrastructure as Code (IaC)

Despite choosing Hugo for Keep It Simple Stupid reasons, I had to add something overcomplicated to keep it interesting. I've used [OpenTofu](check capitalisation, add link) IaC to manage my Azure deployment. OpenTofu is an open source equivelant to terraform, compatible with (tf lang? What's it called, fact check this line). The infrastructure is a static <what's it called> on Azure.

The setup lives in `/infra`.

About tofu / azure.

### CI/CD

About CI/CD.

Conclusion
