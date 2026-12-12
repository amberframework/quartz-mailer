#!/usr/bin/ruby
# Draws quartz-mailer's README art into docs/brand/: hero, badges, link-preview card source.
require_relative "art_kit"
ArtKit.setup(ARGV[0], ARGV[1], File.expand_path("..", __dir__))
K = ArtKit

def motif(p, scale_id)
  # A code card on the left and an envelope that flies to an inbox on the right.
  code = [["WelcomeMailer.new(", "#ECE7DD"], ["  name, email", "#A79B86"], [").deliver", "#ECE7DD"]]
  lines = code.each_with_index.map { |(t, c), i| K.text_at("FiraMono-Medium", 17, t, left: 24, baseline: 62 + i * 30, fill: c) }.join
  <<-M
<g transform="translate(0 40)">
  <rect x="0" y="0" width="250" height="132" rx="14" fill="#{p[:ink]}" stroke="#{p[:edge]}" stroke-width="1.5"/>
  <circle cx="22" cy="20" r="5" fill="#{p[:line]}"/><circle cx="40" cy="20" r="5" fill="#{p[:accent]}"/><circle cx="58" cy="20" r="5" fill="#{p[:good]}"/>
  #{lines}
  <path d="M250 70 C 290 70, 300 112, 340 112" fill="none" stroke="#{p[:accent]}" stroke-width="2.5" stroke-dasharray="7 8" class="trail"/>
  <g class="fly">
    <rect x="262" y="88" width="64" height="44" rx="6" fill="#{p[:panel]}" stroke="#{p[:accent]}" stroke-width="2.5"/>
    <path d="M262 92 L294 114 L326 92" fill="none" stroke="#{p[:accent]}" stroke-width="2.5" stroke-linejoin="round"/>
  </g>
  <g transform="translate(350 70)">
    <path d="M0 40 L0 90 Q0 98 8 98 L132 98 Q140 98 140 90 L140 40 L108 40 L100 56 L40 56 L32 40 Z" fill="#{p[:panel]}" stroke="#{p[:edge]}" stroke-width="2"/>
    <path d="M10 40 L28 6 L112 6 L130 40" fill="none" stroke="#{p[:edge]}" stroke-width="2" stroke-linejoin="round"/>
    <circle cx="70" cy="26" r="8" fill="#{p[:good]}" class="ping"/>
  </g>
</g>
  M
end

CSS = <<-CSS
  .fly { animation: fly 3.2s ease-in-out .4s both; }
  .trail { animation: dash 3.2s linear .4s both; opacity: .85; }
  .ping { transform-box: fill-box; transform-origin: center; animation: ping .6s ease-out 3.4s both; }
  @keyframes fly { 0% { transform: translate(0,0); } 70% { transform: translate(100px, 22px) scale(1); opacity: 1; } 100% { transform: translate(122px, 30px) scale(.45); opacity: 0; } }
  @keyframes dash { from { stroke-dashoffset: 200; } to { stroke-dashoffset: 0; } }
  @keyframes ping { 0% { transform: scale(0); } 70% { transform: scale(1.4); } 100% { transform: scale(1); } }
CSS

ArtKit::PALETTES.each do |mode, p|
  body = K.ground(p, 1280, 440) +
    K.hero_text(p, name: "Quartz Mailer", kicker: "Crystal shard  /  email", headline: ["Compose it in Crystal.", "Deliver it anywhere."],
                subline: ["Subject, recipients, text and HTML bodies", "in one small class."]) +
    %(<g transform="translate(700 60)">#{motif(p, mode)}</g>)
  K.write("hero-#{mode}.svg", K.svg(1280, 440, "Quartz Mailer",
    "A small Crystal class calls deliver; an envelope travels from the code card into an inbox and a green dot confirms it arrived.", CSS, body))
  K.write("badges-#{mode}.svg", K.badge_row(p, [["language", "Crystal"], ["transport", "SMTP"], ["templates", "Kilt"], ["license", "MIT"]],
    "Quartz Mailer facts", "Crystal shard, SMTP transport, Kilt templates, MIT license."))
end
K.write("social.svg", K.social(ArtKit::PALETTES["dark"], name: "Quartz Mailer", line1: "Compose it in Crystal.", line2: "Deliver it anywhere.",
  motif: motif(ArtKit::PALETTES["dark"], "dark").sub('<g transform="translate(0 40)">', '<g transform="translate(0 40) scale(1.0)">')))
