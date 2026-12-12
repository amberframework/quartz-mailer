# Shared drawing helpers for the README art: palettes, brand text as vector
# outlines (GitHub's image proxy blocks fonts inside SVGs), the hero frame, the
# badge row and the link-preview card. Each repository's art.rb supplies its own
# motif. Fonts: Michroma, Fira Sans, Fira Mono (the AgentC brand fonts).
#
#   /usr/bin/ruby docs/brand/source/art.rb TEXTPATH_BINARY FONTS_DIR
require "fileutils"

module ArtKit
  PALETTES = {
    "dark" => { ground: "#23293A", ground2: "#1B2030", panel: "#2B3245", accent: "#DAB56E", text: "#ECE7DD", muted: "#A79B86",
                line: "#D2744A", good: "#6FA58C", bad: "#E0705A", grid: "#3A4258", ink: "#151A26", edge: "#4A5370", track: "#353D52" },
    "light" => { ground: "#F1ECE3", ground2: "#E8E1D3", panel: "#FBF8F2", accent: "#8A6A1F", text: "#23293A", muted: "#6F6553",
                 line: "#B4532A", good: "#3F7A5F", bad: "#B23A26", grid: "#DDD3C2", ink: "#23293A", edge: "#B9A988", track: "#E6DDCD" },
  }.freeze

  class << self
    attr_accessor :textpath, :fonts, :out_dir

    def setup(textpath, fonts, out_dir)
      abort("usage: art.rb TEXTPATH FONTS_DIR") unless textpath && fonts
      @textpath = textpath
      @fonts = fonts
      @out_dir = out_dir
      FileUtils.mkdir_p(out_dir)
    end

    def shape(font, size, words, tracking = 0)
      output = IO.popen([@textpath, File.join(@fonts, "#{font}.ttf"), size.to_s, tracking.to_s, words], &:read)
      width, path_data = output.strip.split("\t", 2)
      [width.to_f, path_data]
    end

    def text_at(font, size, words, left:, baseline:, fill:, tracking: 0, anchor: :start, klass: nil, opacity: nil)
      width, path_data = shape(font, size, words, tracking)
      left -= width if anchor == :end
      left -= width / 2 if anchor == :middle
      extra = ""
      extra += %( class="#{klass}") if klass
      extra += %( opacity="#{opacity}") if opacity
      %(<path#{extra} transform="translate(#{left.round(2)} #{baseline})" fill="#{fill}" d="#{path_data}"/>)
    end

    def width_of(font, size, words, tracking = 0)
      shape(font, size, words, tracking).first
    end

    def write(name, text)
      File.write(File.join(@out_dir, name), text)
    end

    def esc(s)
      s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;")
    end

    def svg(width, height, title, desc, css, body)
      <<-SVG
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 #{width} #{height}" width="#{width}" height="#{height}" role="img" aria-labelledby="t d">
<title id="t">#{esc(title)}</title>
<desc id="d">#{esc(desc)}</desc>
<style>
#{css}
  @media (prefers-reduced-motion: reduce) { * { animation: none !important; } }
</style>
#{body}
</svg>
      SVG
    end

    # The shared frame: ground, brand corner, kicker, headline lines, subline.
    # Returns the left-column markup; motif goes to the right.
    def hero_text(p, name:, kicker:, headline:, subline:, top: 0)
      out = []
      out << text_at("Michroma-Regular", 17, name.upcase, left: 72, baseline: 78 + top, fill: p[:accent], tracking: 0.18)
      out << text_at("FiraMono-Medium", 14, kicker.upcase, left: 72, baseline: 112 + top, fill: p[:muted], tracking: 0.12)
      headline.each_with_index do |line, i|
        out << text_at("FiraSans-SemiBold", 42, line, left: 72, baseline: 188 + top + i * 52, fill: p[:text])
      end
      base = 188 + top + headline.size * 52 + 14
      subline.each_with_index do |line, i|
        out << text_at("FiraSans-Regular", 19, line, left: 72, baseline: base + i * 27, fill: p[:muted])
      end
      out.join("\n")
    end

    def ground(p, w, h, id = "g")
      <<-G
<defs><linearGradient id="#{id}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#{p[:ground]}"/><stop offset="1" stop-color="#{p[:ground2]}"/></linearGradient></defs>
<rect width="#{w}" height="#{h}" fill="url(##{id})"/>
<rect x="0" y="#{h - 5}" width="#{w}" height="5" fill="#{p[:accent]}" opacity=".9"/>
      G
    end

    # A row of plates: [[label, value], ...] drawn left to right.
    def badge_row(p, items, title, desc)
      x = 0
      pieces = []
      items.each do |label, value|
        lw = width_of("FiraMono-Medium", 13, label.upcase, 0.08)
        vw = width_of("FiraSans-SemiBold", 15, value)
        total = lw + vw + 44
        pieces << %(<g transform="translate(#{x} 0)"><rect width="#{total.round(1)}" height="38" rx="9" fill="#{p[:panel]}" stroke="#{p[:edge]}" stroke-width="1.5"/>) +
          text_at("FiraMono-Medium", 13, label.upcase, left: 16, baseline: 24, fill: p[:muted], tracking: 0.08) +
          %(<rect x="#{(lw + 28).round(1)}" y="9" width="1.5" height="20" fill="#{p[:edge]}"/>) +
          text_at("FiraSans-SemiBold", 15, value, left: lw + 40, baseline: 25, fill: p[:text]) + "</g>"
        x += total + 12
      end
      svg((x - 12).ceil + 4, 44, title, desc, "", %(<g transform="translate(2 3)">#{pieces.join}</g>))
    end

    # The 1280 x 640 link-preview card from a hero body at larger scale.
    def social(p, name:, line1:, line2:, motif:)
      body = ground(p, 1280, 640) +
        text_at("Michroma-Regular", 30, name.upcase, left: 80, baseline: 150, fill: p[:accent], tracking: 0.16) +
        text_at("FiraSans-SemiBold", 54, line1, left: 80, baseline: 270, fill: p[:text]) +
        text_at("FiraSans-SemiBold", 54, line2, left: 80, baseline: 335, fill: p[:text]) +
        text_at("FiraMono-Medium", 18, "AMBER FRAMEWORK  /  AGENTC CONSULTING", left: 80, baseline: 560, fill: p[:muted], tracking: 0.12) +
        %(<g transform="translate(790 190) scale(0.8)">#{motif}</g>)
      svg(1280, 640, "#{name} link preview", line1 + " " + line2, "", body)
    end
  end
end
