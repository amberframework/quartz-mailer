<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/brand/hero-dark.svg">
  <img alt="Quartz Mailer: a Crystal class calls deliver and an envelope travels from the code card into an inbox" src="docs/brand/hero-light.svg" width="100%">
</picture>
</p>

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/brand/badges-dark.svg">
  <img alt="Crystal shard, SMTP transport, Kilt templates, MIT license" src="docs/brand/badges-light.svg">
</picture>
</p>

Quartz Mailer sends email from a Crystal program. You write one small class per message: recipients, subject, a text body, an HTML body. `deliver` hands it to SMTP through [crystal-email](https://github.com/arcage/crystal-email).

> [!NOTE]
> **Building on Amber V2?** Amber V2 ships its own mailer, `Amber::Mailer`, with SMTP and in-memory adapters. Start with the [Amber V2 mailer guide](https://github.com/amberframework/amber/blob/v2-dev/docs/guides/mailer.md). Quartz Mailer is for Crystal programs and Amber 1.x apps that already use it.

## Install

```yaml
dependencies:
  quartz_mailer:
    github: amberframework/quartz-mailer
    version: 0.8.0
```

```sh
shards-alpha install   # or: minecart install
```

## Send a message

```crystal
require "quartz_mailer"

class WelcomeMailer < Quartz::Composer
  def sender
    address email: "info@example.com", name: "Example"
  end

  def initialize(name : String, email : String)
    to name: name, email: email # call it again to add more recipients
    subject "Welcome"
    header "X-Custom-Header", "value" # call it again to add more headers
    text "Hello #{name}, welcome aboard."
    html "<p>Hello #{name}, welcome aboard.</p>"
  end
end

WelcomeMailer.new("Ada", "ada@example.com").deliver
```

`to`, `cc` and `bcc` each take an address, a name and an address, or an array of addresses. `remove_to_recipient`, `remove_cc_recipient` and `remove_bcc_recipient` take them back out:

```crystal
remove_to_recipient email: "to@example.com"
```

## Configure the connection

<!-- Every default below is read from src/quartz_mailer/config.cr. -->

> [!IMPORTANT]
> Sending is **off by default**. Until `smtp_enabled` is `true` and `helo_domain` is set, `deliver` logs a warning and sends nothing.

```crystal
Quartz.config do |config|
  config.smtp_enabled = true
  config.smtp_address = "smtp.example.com" # default 127.0.0.1
  config.smtp_port = 587                   # default 1025
  config.helo_domain = "example.com"
  config.use_tls = EMail::Client::TLSMode::STARTTLS # NONE (default), STARTTLS or SMTPS
  config.use_authentication = true
  config.username = "mailer"
  config.password = ENV["SMTP_PASSWORD"]
end
```

## Render a template

`render` reads a file under `src/views/` with [Kilt](https://github.com/jeromegn/kilt), which picks the template engine from the file extension. ECR works as is; for another engine such as Slang, add its shard and require it.

```crystal
text render("mailers/welcome_mailer.text.ecr")
html render("mailers/welcome_mailer.html.ecr", "mailer_layout.html.ecr") # layout from src/views/layouts/
```

## Many recipients

```crystal
class AnnouncementMailer < Quartz::Composer
  def sender
    address email: "info@example.com", name: "Example"
  end

  def initialize(to_emails : Array(String), cc_emails = [] of String, headers = {} of String => String)
    to_emails.each { |email| to email }
    cc_emails.each { |email| cc email }
    headers.each { |name, value| header name, value }
    subject "Announcement"
    text "Read the news at https://example.com"
  end
end
```

## Develop

```sh
shards-alpha install
crystal-alpha spec
```

The specs pass on crystal-alpha 1.22.3 (65 examples, 0 failures). Specs do not need a mail server: they build messages without delivering them.

## Contribute

Read [CONTRIBUTING.md](.github/CONTRIBUTING.md): claim an issue with `/claim`, then open a pull request that links it. Report a vulnerability as [SECURITY.md](SECURITY.md) describes.

---

<p align="center">
<a href="https://agentc.consulting"><sub>Maintained with <b>AgentC Consulting</b></sub></a>
</p>
