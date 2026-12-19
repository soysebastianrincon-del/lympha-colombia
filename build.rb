# encoding: utf-8
# Generador del sitio de Lympha. Uso:  ruby build.rb   → crea la carpeta sitio/
# Editar textos aquí; no editar el HTML de sitio/ a mano.
require "fileutils"
require "json"

ROOT = __dir__
OUT  = File.join(ROOT, "sitio")
BASE = "https://lymphacolombia.com"          # dominio definitivo (comprado en mi.com.co)
TEL_DISPLAY = "324 233 4464"
TEL  = "+573242334464"
WA_NUM = "573242334464"
ADDRESS = "Av. Calle 127 # 20-16, Consultorio 210"
CITY = "Bogotá, Colombia"
IG = "https://www.instagram.com/lympha.colombia/"
HORARIO = "Lunes a viernes, 8:00 a. m. a 5:00 p. m."
HORARIO_CORTO = "Lunes a viernes, 8 a. m. a 5 p. m."
ZONA = "Norte de Bogotá · Av. Calle 127"
# Google Analytics: pegar aquí el ID de medición (G-XXXXXXX) cuando exista la propiedad del cliente.
# Mientras esté vacío, la web no carga Analytics ni muestra el aviso de cookies.
GA_ID = ""
MAPS = "https://www.google.com/maps/search/?api=1&query=" + "Av. Calle 127 # 20-16 Consultorio 210 Bogotá".gsub(" ", "+").gsub("#", "%23")

def wa(msg = "Hola Lympha, quiero agendar una valoración.")
  "https://wa.me/#{WA_NUM}?text=" + msg.gsub(" ", "%20").gsub("á","%C3%A1").gsub("é","%C3%A9").gsub("í","%C3%AD").gsub("ó","%C3%B3").gsub("ú","%C3%BA").gsub("ñ","%C3%B1").gsub(",", "%2C").gsub("?", "%3F").gsub("¿","%C2%BF")
end

# ---------- Íconos (trazo 1.75, estilo lineal) ----------
ICONS = {
  arrow: '<path d="M5 12h14M13 6l6 6-6 6"/>',
  chev: '<path d="m6 9 6 6 6-6"/>',
  menu: '<path d="M4 7h16M4 12h16M4 17h16"/>',
  check: '<path d="M20 6 9 17l-5-5"/>',
  plus: '<path d="M12 5v14M5 12h14"/>',
  phone: '<path d="M22 16.9v3a2 2 0 0 1-2.2 2 19.8 19.8 0 0 1-8.6-3.1 19.5 19.5 0 0 1-6-6A19.8 19.8 0 0 1 2.1 4.2 2 2 0 0 1 4.1 2h3a2 2 0 0 1 2 1.7c.1.9.4 1.8.7 2.7a2 2 0 0 1-.5 2.1L8 9.8a16 16 0 0 0 6 6l1.3-1.3a2 2 0 0 1 2.1-.4c.9.3 1.8.6 2.7.7a2 2 0 0 1 1.7 2z"/>',
  pin: '<path d="M20 10c0 6-8 12-8 12S4 16 4 10a8 8 0 0 1 16 0z"/><circle cx="12" cy="10" r="3"/>',
  ig: '<rect x="3" y="3" width="18" height="18" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.5" cy="6.5" r=".6" fill="currentColor"/>',
  steth: '<path d="M6 3v6a5 5 0 0 0 10 0V3"/><path d="M11 14v1a5 5 0 0 0 10 0v-2"/><circle cx="21" cy="11" r="2"/><path d="M4 3h4M14 3h4"/>',
  hands: '<path d="M11 14h2a2 2 0 1 0 0-4h-3c-.6 0-1.1.2-1.4.6L3 16"/><path d="m7 20 1.6-1.4c.3-.4.8-.6 1.4-.6h4c1.1 0 2.1-.4 2.8-1.2l4.6-4.4a2 2 0 0 0-2.8-2.8L14.8 13.4"/><path d="m2 15 6 6"/>',
  shield: '<path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/><path d="m9 12 2 2 4-4"/>',
  clock: '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>',
}
def icon(name, cls = nil)
  %(<svg #{cls ? %(class="#{cls}" ) : ""}viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">#{ICONS[name]}</svg>)
end
WA_SVG = '<svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M17.5 14.4c-.3-.1-1.8-.9-2-1-.3-.1-.5-.1-.7.1-.2.3-.8 1-.9 1.2-.2.2-.3.2-.6.1-.3-.1-1.3-.5-2.4-1.5-.9-.8-1.5-1.8-1.7-2.1-.2-.3 0-.5.1-.6l.4-.5.3-.5c.1-.2 0-.4 0-.5l-.9-2.2c-.2-.6-.5-.5-.7-.5h-.6c-.2 0-.5.1-.8.4-.3.3-1 1-1 2.5s1.1 2.9 1.2 3.1c.1.2 2.1 3.2 5.1 4.5.7.3 1.3.5 1.7.6.7.2 1.4.2 1.9.1.6-.1 1.8-.7 2-1.4.2-.7.2-1.3.2-1.4-.1-.2-.3-.3-.6-.4zM12 21.8c-1.8 0-3.5-.5-5-1.4l-.4-.2-3.7 1 1-3.6-.2-.4A9.8 9.8 0 1 1 12 21.8zm8.4-18.2A11.8 11.8 0 0 0 1.8 17.9L.2 24l6.3-1.6A11.8 11.8 0 0 0 24 12a11.7 11.7 0 0 0-3.6-8.4z"/></svg>'

def btn(label, href, cls = "", ico = :arrow, ext: false)
  t = ext ? %( target="_blank" rel="noopener") : ""
  %(<a class="btn #{cls}" href="#{href}"#{t}>#{label}<span class="ico">#{icon(ico)}</span></a>)
end
def btn_wa(label = "Agenda tu valoración", msg = nil, cls = "")
  btn(label, msg ? wa(msg) : wa, cls, ext: true)
end

# ---------- Mapa de páginas ----------
TRAT = [
  { slug: "lipedema", name: "Lipedema", short: "Valoración, manejo conservador y cirugía cuando está indicada.",
    subs: [["tratamiento-conservador", "Tratamiento conservador del lipedema"], ["cirugia-de-lipedema", "Cirugía de lipedema"]] },
  { slug: "linfedema", name: "Linfedema", short: "Terapia descongestiva compleja, drenaje y compresión.",
    subs: [["terapia-descongestiva-compleja", "Terapia descongestiva compleja"], ["drenaje-linfatico-manual", "Drenaje linfático manual"]] },
  { slug: "rehabilitacion-oncologica", name: "Rehabilitación oncológica", short: "Acompañamiento durante y después del tratamiento del cáncer.",
    subs: [["fisioterapia-oncologica", "Fisioterapia oncológica"]] },
]

$pages = []
def page(path, title:, desc:, body:, img: "assets/img/especialista-lympha.jpg", schema: nil, faq: nil, wa: nil, topic: nil)
  $pages << { path: path, title: title, desc: desc, body: body, img: img, schema: schema, faq: faq, wa: wa, topic: topic }
end

# ---------- SEO: datos estructurados ----------
def strip_tags(h) = h.gsub(/<[^>]+>/, "").gsub("&nbsp;", " ").strip
CRUMB_NAMES = { "tratamientos" => "Tratamientos", "resultados" => "Resultados", "nosotros" => "Nosotros", "contacto" => "Contacto" }
def crumb_name(slug)
  CRUMB_NAMES[slug] || TRAT.find { |t| t[:slug] == slug }&.dig(:name) ||
    TRAT.flat_map { |t| t[:subs] }.find { |s, _| s == slug }&.last || slug
end
def breadcrumb_schema(path)
  segs = path.split("/").reject(&:empty?)
  items = [{ "@type" => "ListItem", "position" => 1, "name" => "Inicio", "item" => "#{BASE}/" }]
  segs.each_with_index do |sg, i|
    items << { "@type" => "ListItem", "position" => i + 2, "name" => crumb_name(sg), "item" => "#{BASE}/#{segs[0..i].join("/")}/" }
  end
  { "@context" => "https://schema.org", "@type" => "BreadcrumbList", "itemListElement" => items }
end
def faq_schema(items)
  { "@context" => "https://schema.org", "@type" => "FAQPage",
    "mainEntity" => items.map { |q, a| { "@type" => "Question", "name" => q, "acceptedAnswer" => { "@type" => "Answer", "text" => strip_tags(a) } } } }
end
def medical_page_schema(p, canon)
  type, name = p[:topic]
  { "@context" => "https://schema.org", "@type" => "MedicalWebPage", "name" => p[:title], "description" => p[:desc], "url" => canon,
    "inLanguage" => "es-CO", "audience" => { "@type" => "MedicalAudience", "audienceType" => "Patient" },
    "about" => { "@type" => type, "name" => name },
    "publisher" => { "@id" => "#{BASE}/#clinica" },
    "potentialAction" => { "@type" => "ReserveAction", "name" => "Agendar valoración por WhatsApp", "target" => wa("Hola Lympha, quiero agendar una valoración para #{name.downcase}.") } }
end
def ld(obj) = %(<script type="application/ld+json">#{JSON.generate(obj).gsub("</", "<\\/")}</script>)

# prefijo relativo según profundidad
def rel(path)
  path == "" ? "" : "../" * path.count("/")
end
def u(cur, target) # enlace relativo de la página cur a target ("" = inicio, "tratamientos/" ...)
  r = rel(cur)
  target == "" ? (r.empty? ? "./" : r) : r + target
end

# ---------- Fuentes locales y CSS en línea (carga más rápida en celular) ----------
UR = "U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD"
def font_faces(r)
  "@font-face{font-family:'Figtree';font-style:normal;font-weight:400 600;font-display:swap;src:url(#{r}assets/fonts/figtree-latin.woff2) format('woff2');unicode-range:#{UR}}" \
  "@font-face{font-family:'Newsreader';font-style:italic;font-weight:400;font-display:swap;src:url(#{r}assets/fonts/newsreader-italic-latin.woff2) format('woff2');unicode-range:#{UR}}"
end
def min_css(c)
  c.gsub(%r{/\*.*?\*/}m, "").gsub(/\s*\n\s*/, "").gsub(/\s*([{};,>])\s*/, '\1').gsub(/;}/, "}")
end
CSS_MIN = min_css(File.read(File.join(ROOT, "src/styles.css"), encoding: "UTF-8"))

# ---------- Plantilla ----------
def nav(cur)
  a = ->(t, l) { cur == t ? %(<a href="#{u(cur, t)}" aria-current="page">#{l}</a>) : %(<a href="#{u(cur, t)}">#{l}</a>) }
  trat_items = TRAT.map { |t| %(<li><a href="#{u(cur, "tratamientos/#{t[:slug]}/")}">#{t[:name]}<small>#{t[:short]}</small></a></li>) }.join
  mobile_trat = TRAT.map { |t| %(<a class="sub" href="#{u(cur, "tratamientos/#{t[:slug]}/")}">#{t[:name]}</a>) }.join
  <<~HTML
  <header class="nav">
    <div class="wrap">
      <nav class="nav__bar" aria-label="Principal">
        <a class="brand" href="#{u(cur, "")}" aria-label="Lympha, inicio">
          <img class="sym" src="#{rel(cur)}assets/brand/simbolo.png" alt="" width="420" height="380">
          <img class="word" src="#{rel(cur)}assets/brand/wordmark.png" alt="Lympha" width="400" height="114">
        </a>
        <ul class="nav__links">
          <li>#{a.("", "Inicio")}</li>
          <li><details class="dd"><summary>Tratamientos #{icon(:chev)}</summary>
            <ul class="dd__menu"><li><a href="#{u(cur, "tratamientos/")}">Todos los tratamientos<small>Valoración especializada y plan integral</small></a></li>#{trat_items}</ul></details></li>
          <li>#{a.("resultados/", "Resultados")}</li>
          <li>#{a.("nosotros/", "Nosotros")}</li>
          <li>#{a.("contacto/", "Contacto")}</li>
        </ul>
        #{btn_wa("Agenda tu valoración", nil, "nav__cta")}
        <details class="menu-m"><summary aria-label="Abrir menú">#{icon(:menu)}</summary>
          <div class="menu-m__panel">
            <a href="#{u(cur, "")}">Inicio</a>
            <a href="#{u(cur, "tratamientos/")}">Tratamientos</a>#{mobile_trat}
            <a href="#{u(cur, "resultados/")}">Resultados</a>
            <a href="#{u(cur, "nosotros/")}">Nosotros</a>
            <a href="#{u(cur, "contacto/")}">Contacto</a>
            #{btn_wa}
          </div>
        </details>
      </nav>
    </div>
  </header>
  HTML
end

def footer(cur, msg = nil)
  <<~HTML
  <footer class="foot">
    <div class="wrap">
      <div class="foot__grid">
        <div class="foot__brand">
          <img src="#{rel(cur)}assets/brand/logo.png" alt="Lympha" width="300" height="286" loading="lazy">
          <p>Centro especializado en lipedema y linfedema. Tratamiento integral de enfermedades linfáticas y rehabilitación oncológica en Bogotá.</p>
        </div>
        <div><h2 class="foot__h">Tratamientos</h2><ul>
          #{TRAT.map { |t| %(<li><a href="#{u(cur, "tratamientos/#{t[:slug]}/")}">#{t[:name]}</a></li>) }.join}
          <li><a href="#{u(cur, "tratamientos/linfedema/drenaje-linfatico-manual/")}">Drenaje linfático manual</a></li>
        </ul></div>
        <div><h2 class="foot__h">Lympha</h2><ul>
          <li><a href="#{u(cur, "nosotros/")}">Nosotros</a></li>
          <li><a href="#{u(cur, "resultados/")}">Resultados</a></li>
          <li><a href="#{u(cur, "contacto/")}">Contacto</a></li>
          <li><a href="#{IG}" target="_blank" rel="noopener">Instagram</a></li>
        </ul></div>
        <div><h2 class="foot__h">Visítanos</h2><ul>
          <li><a href="#{MAPS}" target="_blank" rel="noopener">#{ADDRESS}<br>#{CITY}</a></li>
          <li><a href="tel:#{TEL}">#{TEL_DISPLAY}</a></li>
          <li>#{HORARIO}</li>
          <li><a href="#{wa}" target="_blank" rel="noopener">Escríbenos por WhatsApp</a></li>
        </ul></div>
      </div>
      <div class="foot__legal">
        <span>© #{Time.now.year} Lympha. Todos los derechos reservados.</span>
        <span>Diseño web: <a href="https://agenciasincemarketing.com/" target="_blank" rel="noopener" title="Since, agencia de marketing digital en Colombia">Since</a></span>
        <span>La información de este sitio es educativa y no reemplaza una valoración médica.</span>
        #{GA_ID.empty? ? "" : %(<button type="button" class="linkish" data-cookies>Configurar cookies</button>)}
      </div>
    </div>
  </footer>
  <a class="wa-float" href="#{msg ? wa(msg) : wa}" target="_blank" rel="noopener" aria-label="Escribir a Lympha por WhatsApp">#{WA_SVG}</a>
  <div class="mbar" role="region" aria-label="Agendar cita">
    <a class="mbar__wa" href="#{msg ? wa(msg) : wa}" target="_blank" rel="noopener">#{WA_SVG}<span>Agendar por WhatsApp</span></a>
    <a class="mbar__tel" href="tel:#{TEL}" aria-label="Llamar a Lympha al #{TEL_DISPLAY}">#{icon(:phone)}<span>Llamar</span></a>
  </div>
  #{GA_ID.empty? ? "" : cookie_banner(cur)}
  HTML
end

def cookie_banner(cur)
  <<~HTML
  <div class="ck" id="ck" hidden role="dialog" aria-live="polite" aria-label="Aviso de cookies">
    <p>Usamos cookies para que el sitio funcione y, si aceptas, para medir las visitas con Google Analytics.</p>
    <div class="ck__b"><button type="button" class="btn btn--sm" data-ck="si">Aceptar</button><button type="button" class="btn btn--sm" data-ck="no">Rechazar</button></div>
  </div>
  <script>window.LYMPHA_GA="#{GA_ID}"</script>
  HTML
end

def cta(cur, title = %(No tienes que <em class="s">vivirlo sola.</em>), text = "Una valoración correcta es el primer paso. Escríbenos y agenda tu consulta con el especialista en lipedema y linfedema.")
  <<~HTML
  <section class="cta" aria-labelledby="cta-t">
    <div class="cta__frame">
      <img class="sym" src="#{rel(cur)}assets/brand/simbolo.png" alt="" width="420" height="380" loading="lazy">
      <div class="wrap rv">
        <h2 id="cta-t">#{title}</h2>
        <p>#{text}</p>
        <div class="btn-row">#{btn_wa("Agenda tu valoración", nil, "btn--light")}<a class="btn btn--ghost" href="tel:#{TEL}">Llamar al #{TEL_DISPLAY}</a></div>
      </div>
    </div>
  </section>
  HTML
end

def phead(cur, crumbs:, h1:, lead:, img: nil, book: nil)
  cr = crumbs.map { |(l, t)| t ? %(<li><a href="#{u(cur, t)}">#{l}</a></li>) : %(<li aria-current="page">#{l}</li>) }.join
  bg = img ? %(<img class="bg" src="#{rel(cur)}#{img}" alt="" fetchpriority="high">) : ""
  bk = book ? %(<div class="phead__book">#{btn_wa("Agenda tu valoración", book, "btn--light")}<p class="phead__meta">#{icon(:pin)}<span>#{ZONA}<br>#{HORARIO_CORTO}</span></p></div>) : ""
  <<~HTML
  <section class="phead">
    <div class="phead__frame">#{bg}
      <div class="wrap">
        <ol class="crumbs">#{cr}</ol>
        <h1>#{h1}</h1>
        <p class="lead">#{lead}</p>
        #{bk}
      </div>
    </div>
  </section>
  HTML
end

def faq(items)
  %(<div class="faq">) + items.map { |q, a| %(<details><summary>#{q}<span class="pm">#{icon(:plus)}</span></summary><div class="a"><p>#{a}</p></div></details>) }.join + "</div>"
end

# tags: true cuando la foto no trae las etiquetas ANTES / DESPUÉS impresas
def result(cur, file, alt, cap, sub, tags = false)
  t = tags ? %(<span class="ba__tag l">Antes</span><span class="ba__tag r">Después</span>) : ""
  w, h = img_size("assets/img/#{file}")
  # Proporción real de cada foto: así nunca se recorta ningún lado (ej. el brazo derecho en linfedema de brazo)
  %(<figure class="ba ba--res rv"><div class="ba__stage" style="--ar:1/1;--real:#{w}/#{h}"><img src="#{rel(cur)}assets/img/#{file}" alt="#{alt}" loading="lazy" decoding="async" width="#{w}" height="#{h}">#{t}</div><figcaption>#{cap}<span>#{sub}</span></figcaption></figure>)
end

$sizes = {}
def img_size(path)
  $sizes[path] ||= begin
    f = File.join(ROOT, path)
    if system("which sips > /dev/null 2>&1")
      out = `sips -g pixelWidth -g pixelHeight "#{f}"`
      [out[/pixelWidth: (\d+)/, 1].to_i, out[/pixelHeight: (\d+)/, 1].to_i]
    else
      `python3 -c "from PIL import Image;print(*Image.open('#{f}').size)"`.split.map(&:to_i)
    end
  end
end

RESULTS = [
  ["resultado-linfedema-severo-frontal.jpg", "Piernas con linfedema severo antes y después del tratamiento, vista frontal", "Linfedema de miembros inferiores", "Antes y después del tratamiento · vista frontal", true],
  ["resultado-lipedema-frontal.jpg", "Piernas de una paciente con lipedema antes y después de la cirugía, vista frontal", "Lipedema", "Antes y después de cirugía de lipedema · vista frontal"],
  ["resultado-linfedema-brazo.jpg", "Brazos de una paciente con linfedema antes y después de la terapia descongestiva", "Linfedema de brazo", "Terapia descongestiva completa · 6 sesiones"],
  ["resultado-linfedema-pierna-izquierda.jpg", "Pierna izquierda con linfedema antes y después del tratamiento", "Linfedema de una pierna", "Antes y después del tratamiento", true],
  ["resultado-linfedema-hombre.jpg", "Paciente hombre con linfedema en una pierna, antes y después", "Linfedema en hombres", "Antes y después del tratamiento", true],
  ["resultado-drenaje-oncologico-cuello.jpg", "Cuello y mandíbula antes y después del drenaje linfático, tras cirugía y radioterapia", "Rehabilitación oncológica", "Drenaje tras cirugía y radioterapia por cáncer de lengua"],
  ["resultado-lipedema-lateral.jpg", "Piernas de una paciente con lipedema antes y después de la cirugía, vista lateral", "Lipedema", "Antes y después de cirugía · vista lateral"],
  ["resultado-lipedema-lateral-2.jpg", "Pierna de una paciente con lipedema antes y después de la cirugía, vista lateral derecha", "Lipedema", "Antes y después de cirugía · vista lateral derecha"],
  ["resultado-linfedema-severo-posterior.jpg", "Piernas con linfedema severo antes y después, vista posterior", "Linfedema de miembros inferiores", "Antes y después · vista posterior", true],
  ["resultado-linfedema-piernas.jpg", "Piernas con linfedema vistas desde atrás, antes y después del tratamiento", "Linfedema de miembros inferiores", "Antes y después del tratamiento"],
]
# Bloque de resultados para las páginas de tratamientos (archivos de RESULTS)
def results_section(cur, files, title, sub, cls = "sec--mist")
  rows = files.map { |f| RESULTS.find { |r| r[0] == f } }.compact
  return "" if rows.empty?
  grid = rows.size == 2 || rows.size == 4 ? "ba-grid ba-grid--2" : "ba-grid"
  <<~HTML
  <section class="sec #{cls}" aria-labelledby="res-t">
    <div class="wrap">
      <div class="shead rv"><h2 id="res-t">#{title}</h2><p>#{sub} <a class="link-arrow" href="#{u(cur, "resultados/")}">Ver todos los resultados #{icon(:arrow)}</a></p></div>
      <div class="#{grid}">#{rows.map { |r| result(cur, *r) }.join}</div>
      <p class="note">#{NOTE}</p>
    </div>
  </section>
  HTML
end
LIPE_RES = %w[resultado-lipedema-frontal.jpg resultado-lipedema-lateral.jpg resultado-lipedema-lateral-2.jpg]
LINF_RES = %w[resultado-linfedema-brazo.jpg resultado-linfedema-severo-frontal.jpg resultado-linfedema-pierna-izquierda.jpg resultado-linfedema-hombre.jpg resultado-linfedema-severo-posterior.jpg resultado-linfedema-piernas.jpg]
ONCO_RES = %w[resultado-drenaje-oncologico-cuello.jpg resultado-linfedema-brazo.jpg]

NOTE = "Fotografías de pacientes reales de Lympha, publicadas con su autorización. Los resultados varían según cada persona, el estadio de la enfermedad y la adherencia al tratamiento."

def layout(p)
  cur = p[:path]
  canon = BASE + "/" + cur
  noindex = cur.end_with?(".html")
  faq_items = cur == "" ? FAQ_HOME : p[:faq]
  schemas = []
  schemas << p[:schema] if p[:schema]
  schemas << breadcrumb_schema(cur) unless cur == "" || noindex
  schemas << faq_schema(faq_items) if faq_items
  schemas << medical_page_schema(p, canon) if p[:topic]
  <<~HTML
  <!doctype html>
  <html lang="es-CO" class="no-js">
  <head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
  <meta name="theme-color" content="#1B3349">
  <meta name="format-detection" content="telephone=no">
  <title>#{p[:title]}</title>
  <meta name="description" content="#{p[:desc]}">
  <meta name="robots" content="#{noindex ? "noindex, follow" : "index, follow, max-image-preview:large"}">
  #{noindex ? "" : %(<link rel="canonical" href="#{canon}">)}
  <meta name="geo.region" content="CO-DC">
  <meta name="geo.placename" content="Bogotá">
  <meta name="theme-color" content="#1B3349">
  <meta property="og:type" content="website">
  <meta property="og:locale" content="es_CO">
  <meta property="og:site_name" content="Lympha">
  <meta property="og:title" content="#{p[:title]}">
  <meta property="og:description" content="#{p[:desc]}">
  <meta property="og:url" content="#{canon}">
  <meta property="og:image" content="#{BASE}/assets/img/og-lympha.jpg">
  <meta property="og:image:width" content="1200">
  <meta property="og:image:height" content="630">
  <meta property="og:image:alt" content="Lympha, centro especializado en lipedema y linfedema en Bogotá">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="#{p[:title]}">
  <meta name="twitter:description" content="#{p[:desc]}">
  <meta name="twitter:image" content="#{BASE}/assets/img/og-lympha.jpg">
  <link rel="icon" type="image/png" sizes="192x173" href="#{rel(cur)}assets/brand/favicon.png">
  <link rel="apple-touch-icon" href="#{rel(cur)}assets/brand/favicon.png">
  <link rel="preload" href="#{rel(cur)}assets/fonts/figtree-latin.woff2" as="font" type="font/woff2" crossorigin>
  <style>#{font_faces(rel(cur))}#{CSS_MIN}</style>
  <script>document.documentElement.classList.replace('no-js','js')</script>
  #{schemas.map { |o| ld(o) }.join("\n")}
  </head>
  <body>
  <a class="skip" href="#contenido">Saltar al contenido</a>
  #{nav(cur)}
  <main id="contenido">
  #{p[:body].call(cur)}
  </main>
  #{footer(cur, p[:wa])}
  <script src="#{rel(cur)}assets/js/main.js" defer></script>
  </body>
  </html>
  HTML
end

SCHEMA_ORG = {
  "@context" => "https://schema.org", "@type" => "MedicalClinic", "@id" => "#{BASE}/#clinica",
  "name" => "Lympha", "alternateName" => "Lympha Colombia",
  "description" => "Centro especializado en lipedema y linfedema en Bogotá. Tratamiento integral de enfermedades linfáticas y rehabilitación oncológica.",
  "url" => "#{BASE}/", "telephone" => TEL,
  "image" => ["#{BASE}/assets/img/equipo-lympha.jpg", "#{BASE}/assets/img/og-lympha.jpg"],
  "logo" => "#{BASE}/assets/brand/logo.png",
  "address" => { "@type" => "PostalAddress", "streetAddress" => ADDRESS, "addressLocality" => "Bogotá", "addressRegion" => "Bogotá D.C.", "addressCountry" => "CO" },
  "hasMap" => MAPS, "areaServed" => { "@type" => "City", "name" => "Bogotá" },
  "medicalSpecialty" => ["Physiotherapy", "PlasticSurgery", "Oncologic"],
  "availableService" => ["Valoración especializada en lipedema y linfedema", "Terapia descongestiva compleja", "Tratamiento conservador del lipedema", "Cirugía de lipedema", "Drenaje linfático manual", "Fisioterapia oncológica"].map { |n| { "@type" => "MedicalTherapy", "name" => n } },
  "openingHoursSpecification" => [{ "@type" => "OpeningHoursSpecification", "dayOfWeek" => %w[Monday Tuesday Wednesday Thursday Friday], "opens" => "08:00", "closes" => "17:00" }],
  "contactPoint" => { "@type" => "ContactPoint", "telephone" => TEL, "contactType" => "Citas", "availableLanguage" => "es" },
  "sameAs" => [IG],
}

# =====================================================================
# INICIO
# =====================================================================
page "", title: "Lympha · Centro especializado en lipedema y linfedema en Bogotá",
  desc: "Valoración especializada, terapia descongestiva, drenaje linfático, cirugía de lipedema y rehabilitación oncológica en Bogotá. Agenda tu valoración en Lympha.",
  schema: SCHEMA_ORG,
  body: ->(c) { <<~HTML }
  <section class="hero">
    <div class="hero__frame">
      <img class="bg" src="assets/img/equipo-lympha.jpg" alt="Equipo de Lympha en la recepción del centro, en Bogotá" fetchpriority="high" width="960" height="1280">
      <img class="hero__sym" src="assets/brand/simbolo.png" alt="" width="420" height="380">
      <div class="hero__inner">
        <div>
          <h1>Lipedema y linfedema, tratados <em class="s">de forma integral</em></h1>
          <p class="lead">Somos un centro especializado en Bogotá. Diagnosticamos con precisión y acompañamos cada etapa: fisioterapia, compresión, drenaje, cirugía cuando está indicada y rehabilitación oncológica.</p>
          <div class="btn-row">#{btn_wa("Agenda tu valoración", nil, "btn--light")}<a class="btn btn--ghost" href="tratamientos/">Ver tratamientos</a></div>
        </div>
        <ul class="hero__facts">
          <li>Centro especializado en lipedema y linfedema</li>
          <li>Rehabilitación oncológica</li>
        </ul>
      </div>
    </div>
  </section>

  <section aria-label="Qué tratamos">
    <div class="wrap">
      <nav class="conds">
        <a href="tratamientos/lipedema/"><strong>Lipedema #{icon(:arrow)}</strong><span>Dolor, pesadez y volumen desproporcionado en piernas y brazos.</span></a>
        <a href="tratamientos/linfedema/"><strong>Linfedema #{icon(:arrow)}</strong><span>Hinchazón por falla del sistema linfático, primaria o secundaria.</span></a>
        <a href="tratamientos/rehabilitacion-oncologica/"><strong>Rehabilitación oncológica #{icon(:arrow)}</strong><span>Movilidad, fuerza y menos dolor tras el tratamiento del cáncer.</span></a>
        <a href="tratamientos/linfedema/drenaje-linfatico-manual/"><strong>Drenaje linfático #{icon(:arrow)}</strong><span>Técnica manual, siempre según indicación y dentro de un plan.</span></a>
      </nav>
    </div>
  </section>

  <section class="sec">
    <div class="wrap split">
      <div class="split__media rv"><img src="assets/img/especialista-lympha.jpg" alt="Especialista de Lympha con bata blanca en el consultorio" loading="lazy" style="object-position:50% 18%"></div>
      <div class="rv">
        <h2>No es estética, <em class="s">es calidad de vida</em></h2>
        <p class="lead">El lipedema y el linfedema son enfermedades crónicas que muchas veces se confunden con sobrepeso, celulitis o retención de líquidos. Por eso tantas pacientes pasan años sin un diagnóstico.</p>
        <p>En Lympha empezamos por una valoración especializada para entender qué tienes, en qué estadio está y qué necesita tu cuerpo. Con eso armamos un plan que combina fisioterapia especializada, compresión, ejercicio, cuidado de la piel y educación, y, solo cuando está indicada, cirugía.</p>
        <div class="pair">
          <div><h3>#{icon(:steth)} Diagnóstico correcto</h3><p>No todos necesitan cirugía, pero todos necesitan una valoración correcta.</p></div>
          <div><h3>#{icon(:hands)} Acompañamiento real</h3><p>El tratamiento no empieza ni termina en una cirugía: te acompañamos antes, durante y después.</p></div>
        </div>
      </div>
    </div>
  </section>

  <section class="sec sec--dark">
    <div class="wrap">
      <div class="shead rv"><h2>Tratamientos para cada <em class="s">etapa</em></h2><p>Un mismo equipo para el diagnóstico, el manejo conservador, la cirugía y la rehabilitación.</p></div>
      <ul class="rows rv">
        <li><a href="tratamientos/"><h3>Consulta con especialista</h3><p>Valoración enfocada en diagnosticar y tratar de manera adecuada el lipedema y el linfedema.</p><span class="arr">#{icon(:arrow)}</span></a></li>
        <li><a href="tratamientos/linfedema/terapia-descongestiva-compleja/"><h3>Terapia descongestiva compleja</h3><p>Compresión terapéutica, ejercicio, cuidado de la piel, educación y drenaje según indicación.</p><span class="arr">#{icon(:arrow)}</span></a></li>
        <li><a href="tratamientos/lipedema/tratamiento-conservador/"><h3>Tratamiento conservador del lipedema</h3><p>Compresión, movimiento, fisioterapia especializada y manejo del dolor.</p><span class="arr">#{icon(:arrow)}</span></a></li>
        <li><a href="tratamientos/lipedema/cirugia-de-lipedema/"><h3>Cirugía de lipedema</h3><p>En algunos casos, una cirugía especializada para reducir el tejido afectado.</p><span class="arr">#{icon(:arrow)}</span></a></li>
        <li><a href="tratamientos/rehabilitacion-oncologica/fisioterapia-oncologica/"><h3>Fisioterapia oncológica</h3><p>Recupera la movilidad del hombro, la fuerza del brazo y reduce el dolor y la fatiga.</p><span class="arr">#{icon(:arrow)}</span></a></li>
        <li><a href="tratamientos/linfedema/drenaje-linfatico-manual/"><h3>Drenaje linfático manual</h3><p>Una herramienta dentro del plan: no reemplaza la compresión ni el ejercicio.</p><span class="arr">#{icon(:arrow)}</span></a></li>
      </ul>
    </div>
  </section>

  <section class="sec">
    <div class="wrap">
      <div class="shead rv"><h2>Resultados de <em class="s">nuestros pacientes</em></h2><a class="link-arrow" href="resultados/">Ver todos los resultados #{icon(:arrow)}</a></div>
      <div class="ba-grid">
        #{RESULTS.first(3).map { |r| result(c, *r) }.join}
      </div>
      <p class="note">#{NOTE}</p>
    </div>
  </section>

  <section class="sec sec--mist">
    <div class="wrap">
      <div class="shead rv"><h2>Cómo es tu proceso <em class="s">en Lympha</em></h2><p>Cada plan es personal. Este es el camino general que recorremos contigo.</p></div>
      <ol class="steps rv">
        <li><b>uno</b><h3>Valoración</h3><p>Consulta con el especialista: historia clínica, examen y diagnóstico del tipo y estadio.</p></li>
        <li><b>dos</b><h3>Plan integral</h3><p>Definimos el manejo conservador, la compresión y, si está indicada, la cirugía.</p></li>
        <li><b>tres</b><h3>Tratamiento</h3><p>Fisioterapia especializada, terapia descongestiva, drenaje y ejercicio terapéutico.</p></li>
        <li><b>cuatro</b><h3>Seguimiento</h3><p>Controles, educación y autocuidado para mantener los resultados en el tiempo.</p></li>
      </ol>
    </div>
  </section>

  <section class="sec">
    <div class="wrap split split--rev">
      <div class="split__media rv"><img src="assets/img/acompanamiento-paciente.jpg" alt="Profesional de Lympha junto a una paciente en el pasillo del centro" loading="lazy" style="object-position:50% 30%"></div>
      <div class="rv">
        <h2>Un equipo dedicado a <em class="s">la salud linfática</em></h2>
        <p class="lead">Fisioterapeutas especializados en linfología, cirujanos plásticos especializados en lipedema y médicos que trabajan juntos en un mismo plan.</p>
        <a class="link-arrow" href="nosotros/">Conoce al equipo #{icon(:arrow)}</a>
      </div>
    </div>
  </section>

  <section class="sec sec--mist">
    <div class="wrap">
      <div class="shead rv"><h2>Preguntas <em class="s">frecuentes</em></h2><p>Si tu duda no está aquí, escríbenos por WhatsApp.</p></div>
      #{faq(FAQ_HOME)}
    </div>
  </section>

  #{cta(c)}
  HTML

FAQ_HOME = [
  ["¿Cuál es la diferencia entre lipedema y linfedema?", "El lipedema es una acumulación anormal y dolorosa de grasa, casi siempre simétrica en piernas y a veces brazos, que respeta pies y manos y afecta sobre todo a mujeres. El linfedema es una hinchazón causada por una falla del sistema linfático; puede ser de un solo lado y suele afectar también pies o manos. Pueden coexistir, por eso la valoración especializada es clave."],
  ["¿El lipedema es lo mismo que la celulitis?", "No. La celulitis es un cambio estético de la piel. El lipedema es una enfermedad: produce dolor, pesadez, moretones con facilidad y un volumen desproporcionado que no responde a dietas ni ejercicio."],
  ["¿Todas las pacientes con lipedema necesitan cirugía?", "No. No todos necesitan cirugía, pero todos necesitan una valoración correcta. Muchas pacientes mejoran con el tratamiento conservador; la cirugía se considera en algunos casos, según el estadio y la evaluación del especialista."],
  ["¿El drenaje linfático manual cura el linfedema?", "El drenaje es una herramienta valiosa dentro de la terapia descongestiva, pero no reemplaza la compresión ni el ejercicio. Se indica según cada caso y como parte de un plan integral."],
  ["¿Atienden pacientes después de un tratamiento de cáncer?", "Sí. Nuestra rehabilitación oncológica acompaña a pacientes que atraviesan o han finalizado tratamientos oncológicos, para mejorar la movilidad, disminuir molestias y prevenir complicaciones como el linfedema."],
  ["¿Cómo agendo una valoración?", "Escríbenos por WhatsApp al #{TEL_DISPLAY} o llámanos. Te indicamos la disponibilidad y lo que debes llevar a tu primera consulta en #{ADDRESS}, Bogotá."],
]

# =====================================================================
# TRATAMIENTOS (general)
# =====================================================================
page "tratamientos/", title: "Tratamientos para lipedema, linfedema y rehabilitación oncológica · Lympha",
  desc: "Consulta especializada, terapia descongestiva compleja, drenaje linfático manual, cirugía de lipedema y fisioterapia oncológica en Bogotá.",
  img: "assets/img/fisioterapeuta-consultorio.jpg",
  body: ->(c) { <<~HTML }
  #{phead(c, crumbs: [["Inicio", ""], ["Tratamientos", nil]], h1: %(Tratamiento integral de <em class="s">enfermedades linfáticas</em>), lead: "Todo empieza con una valoración especializada. A partir de ahí, combinamos las herramientas que tu caso necesita.", img: "assets/img/fisioterapeuta-consultorio.jpg")}
  <section class="sec">
    <div class="wrap split">
      <div class="split__media rv"><img src="#{rel(c)}assets/img/especialista-lympha.jpg" alt="Especialista en linfedema y lipedema de Lympha" loading="lazy" style="object-position:50% 18%"></div>
      <div class="rv">
        <h2>Consulta con especialista en <em class="s">linfedema y lipedema</em></h2>
        <p class="lead">Valoración especializada enfocada en diagnosticar y tratar de manera adecuada el lipedema y el linfedema.</p>
        <p>A través de una evaluación personalizada buscamos mejorar síntomas como el dolor, la inflamación, la pesadez y los cambios en la movilidad, con un manejo integral para mejorar tu calidad de vida.</p>
        <div class="btn-row">#{btn_wa("Agenda tu valoración", "Hola Lympha, quiero agendar una consulta con el especialista.")}</div>
      </div>
    </div>
  </section>
  #{TRAT.map { |t| <<~T }.join
  <section class="sec #{t[:slug] == "linfedema" ? "sec--mist" : ""}">
    <div class="wrap">
      <div class="shead rv"><h2>#{t[:name]}</h2><p>#{t[:short]} <a class="link-arrow" href="#{t[:slug]}/">Conocer más #{icon(:arrow)}</a></p></div>
      <ul class="rows rv">
        #{t[:subs].map { |s, n| %(<li><a href="#{t[:slug]}/#{s}/"><h3>#{n}</h3><p>#{SUB_SHORT[s]}</p><span class="arr">#{icon(:arrow)}</span></a></li>) }.join}
      </ul>
    </div>
  </section>
  T
  }
  #{cta(c)}
  HTML

SUB_SHORT = {
  "tratamiento-conservador" => "Compresión, ejercicio y movimiento, fisioterapia especializada, manejo del dolor y autocuidado.",
  "cirugia-de-lipedema" => "Cirugía especializada para reducir el tejido adiposo afectado, con valoración previa y control posterior.",
  "terapia-descongestiva-compleja" => "El tratamiento conservador de referencia para el linfedema, en fase intensiva y de mantenimiento.",
  "drenaje-linfatico-manual" => "Técnica manual suave que estimula la circulación linfática, según indicación.",
  "fisioterapia-oncologica" => "Movilidad del hombro, fuerza del brazo, menos dolor y fatiga después del cáncer.",
}

# =====================================================================
# CATEGORÍAS
# =====================================================================
CAT = {
  "lipedema" => {
    title: "Lipedema: diagnóstico y tratamiento en Bogotá · Lympha",
    desc: "El lipedema es una enfermedad, no un problema estético. Valoración especializada, tratamiento conservador y cirugía de lipedema en Bogotá.",
    h1: %(Lipedema: no es estética, <em class="s">es calidad de vida</em>),
    lead: "Una enfermedad crónica de la grasa que causa dolor y pesadez, y que tiene tratamiento.",
    img: "assets/img/resultado-lipedema-frontal.jpg",
    intro: <<~P,
      <h2>¿Qué es el lipedema?</h2>
      <p>El lipedema es una enfermedad crónica en la que el tejido graso se acumula de forma anormal y simétrica, sobre todo en piernas, caderas y a veces brazos. A diferencia del sobrepeso, no responde a dietas ni al ejercicio, y suele doler.</p>
      <p>Afecta casi exclusivamente a mujeres y aparece o empeora en momentos de cambio hormonal: la pubertad, el embarazo o la menopausia. Se estima que hasta el 11&nbsp;% de las mujeres en el mundo podrían tenerlo, y con frecuencia hay antecedentes familiares.</p>
      <p>El 8 de mayo se conmemora el reconocimiento del lipedema como enfermedad por la Organización Mundial de la Salud.</p>
      <h2>Señales para consultar</h2>
    P
    checks: ["Dolor o sensibilidad al tacto en piernas o brazos", "Sensación de pesadez que empeora durante el día", "Moretones que aparecen con facilidad", "Volumen desproporcionado entre la parte superior e inferior del cuerpo", "La grasa no disminuye con dieta ni ejercicio", "Los pies y las manos se mantienen sin cambios"],
    outro: <<~P,
      <h2>Estadios del lipedema</h2>
      <p>Conocer el estadio ayuda a definir el tratamiento. De forma general se describen tres:</p>
      <ul>
        <li><strong>Estadio 1:</strong> la piel se ve lisa, pero al tacto se sienten pequeños nódulos de grasa. Ya puede haber dolor y pesadez.</li>
        <li><strong>Estadio 2:</strong> la superficie de la piel se vuelve irregular, con nódulos más grandes y zonas más blandas.</li>
        <li><strong>Estadio 3:</strong> se forman pliegues o lóbulos de tejido, sobre todo en muslos y rodillas, que pueden dificultar la movilidad.</li>
      </ul>
      <p>Con el tiempo, el lipedema también puede afectar el sistema linfático (lipolinfedema). Por eso es importante un diagnóstico temprano.</p>
      <h2>¿Cómo se trata?</h2>
      <p>El tratamiento no empieza ni termina en una cirugía. La base es el manejo conservador: compresión, ejercicio y movimiento, fisioterapia especializada, manejo del dolor y educación. En algunos casos, según el estadio y la valoración, puede considerarse una cirugía especializada para reducir el tejido afectado.</p>
      <h2>¿Qué incluye tu valoración?</h2>
      <ul>
        <li>Historia clínica: cuándo empezaron los síntomas, antecedentes familiares y cambios hormonales.</li>
        <li>Examen físico de piernas, brazos y distribución de la grasa.</li>
        <li>Diferenciación con obesidad, linfedema, insuficiencia venosa y otras causas de hinchazón.</li>
        <li>Definición del estadio y un plan de tratamiento por escrito.</li>
      </ul>
    P
    results: LIPE_RES,
    res_title: %(Resultados en <em class="s">lipedema</em>),
  },
  "linfedema" => {
    title: "Linfedema: terapia descongestiva y drenaje linfático en Bogotá · Lympha",
    desc: "Tratamiento del linfedema primario y secundario: terapia descongestiva compleja, drenaje linfático manual, compresión y valoración para cirugía en Bogotá.",
    h1: %(Linfedema: deja de <em class="s">normalizar la hinchazón</em>),
    lead: "Cuando el sistema linfático no drena bien, el líquido se acumula. Con el manejo adecuado, se puede controlar.",
    img: "assets/img/resultado-linfedema-brazo.jpg",
    intro: <<~P,
      <h2>¿Qué es el linfedema?</h2>
      <p>El linfedema es una hinchazón crónica que aparece cuando el sistema linfático no logra transportar la linfa de forma adecuada. Puede ser primario, por una alteración del propio sistema linfático, o secundario, después de una cirugía, de la extracción de ganglios, de radioterapia o de otros tratamientos contra el cáncer.</p>
      <p>Sin manejo, la hinchazón tiende a avanzar y la piel se vuelve más firme. Por eso es importante diagnosticarlo temprano y tratarlo con un plan constante.</p>
      <h2>Señales para consultar</h2>
    P
    checks: ["Hinchazón en un brazo, una pierna o ambos", "Sensación de tirantez o de ropa y anillos apretados", "Pesadez y menor movilidad de la extremidad", "Piel más gruesa o endurecida", "Hinchazón después de una cirugía o un tratamiento oncológico", "Infecciones repetidas de la piel en la zona"],
    outro: <<~P,
      <h2>¿Cómo se trata?</h2>
      <p>El tratamiento conservador de referencia es la terapia descongestiva compleja: compresión terapéutica, ejercicio terapéutico, cuidado de la piel, educación y autocuidado, y drenaje linfático manual según indicación. En casos seleccionados se valora si la persona es candidata a cirugía de linfedema.</p>
      <h2>Primario o secundario</h2>
      <ul>
        <li><strong>Linfedema primario:</strong> se debe a una alteración del propio sistema linfático, a veces presente desde el nacimiento. Puede aparecer en la infancia, la adolescencia o la adultez.</li>
        <li><strong>Linfedema secundario:</strong> aparece por un daño al sistema linfático, por ejemplo después de una cirugía de cáncer con extracción de ganglios, de radioterapia, de infecciones o de traumas.</li>
      </ul>
      <h2>¿Por qué no esperar?</h2>
      <p>En sus primeras fases, la hinchazón puede bajar al elevar la extremidad o al descansar. Si no se trata, el tejido se vuelve más firme y fibroso, la extremidad aumenta de volumen y crece el riesgo de infecciones de la piel. Empezar temprano facilita controlar el volumen y mantener los resultados.</p>
      <h2>Cuidados en casa</h2>
      <ul>
        <li>Usar la compresión como te la indiquen.</li>
        <li>Mantener la piel limpia e hidratada y cuidar cualquier herida o picadura.</li>
        <li>Hacer los ejercicios que te enseñemos y mantenerte en movimiento.</li>
        <li>Consultar pronto si la zona se pone roja, caliente o dolorosa, o si tienes fiebre.</li>
      </ul>
    P
    results: LINF_RES,
    res_title: %(Resultados en <em class="s">linfedema</em>),
  },
  "rehabilitacion-oncologica" => {
    title: "Rehabilitación oncológica y fisioterapia después del cáncer · Lympha",
    desc: "Acompañamiento terapéutico para pacientes que atraviesan o terminaron un tratamiento oncológico: movilidad, fuerza, dolor y prevención del linfedema en Bogotá.",
    h1: %(Rehabilitación <em class="s">oncológica</em>),
    lead: "Acompañamiento terapéutico para pacientes que atraviesan o han finalizado tratamientos oncológicos.",
    img: "assets/img/rehabilitacion-oncologica-fisioterapeuta.jpg",
    intro: <<~P,
      <h2>Recuperar el cuerpo después del cáncer</h2>
      <p>Las cirugías, la radioterapia y otros tratamientos oncológicos pueden dejar secuelas: rigidez, pérdida de fuerza, dolor, fatiga o linfedema. Nuestro enfoque busca mejorar la movilidad, disminuir las molestias físicas, prevenir complicaciones y contribuir al bienestar físico y emocional durante la recuperación.</p>
      <h2>¿En qué te ayudamos?</h2>
    P
    checks: ["Mejorar la movilidad del hombro", "Recuperar la fuerza y la función del brazo", "Reducir el dolor y la fatiga", "Prevenir y tratar el linfedema", "Manejar la inflamación después de cirugía y radioterapia", "Acompañamiento en el cáncer de mama y otros tipos de cáncer"],
    outro: <<~P,
      <h2>Un plan que se ajusta a tu momento</h2>
      <p>Trabajamos de la mano con tu equipo tratante y adaptamos cada sesión a la etapa en que estás: durante el tratamiento, justo después o meses más tarde.</p>
      <h2>¿Cuándo consultar?</h2>
      <ul>
        <li>Si tienes rigidez o dolor en el hombro o el cuello después de una cirugía.</li>
        <li>Si sientes el brazo, la pierna o el rostro pesados o hinchados.</li>
        <li>Si notas una sensación de "cuerdas" tirantes bajo la piel de la axila o el brazo.</li>
        <li>Si la fatiga no te deja retomar tus actividades.</li>
        <li>Antes de una cirugía o radioterapia, para conocer tu punto de partida y prevenir complicaciones.</li>
      </ul>
    P
    results: ONCO_RES,
    res_title: %(Resultados en <em class="s">rehabilitación oncológica</em>),
  },
}

TRAT.each do |t|
  d = CAT[t[:slug]]
  path = "tratamientos/#{t[:slug]}/"
  msg = "Hola Lympha, quiero agendar una valoración por #{t[:name].downcase}."
  page path, title: d[:title], desc: d[:desc], img: d[:img], wa: msg, topic: ["MedicalCondition", t[:name]], body: ->(c) { <<~HTML }
    #{phead(c, crumbs: [["Inicio", ""], ["Tratamientos", "tratamientos/"], [t[:name], nil]], h1: d[:h1], lead: d[:lead], img: (d[:img] =~ /resultado/ ? nil : d[:img]), book: msg)}
    <section class="sec">
      <div class="wrap layout-aside">
        <article class="prose rv">
          #{d[:intro]}
          <ul class="checks">#{d[:checks].map { |x| %(<li>#{icon(:check)}<span>#{x}</span></li>) }.join}</ul>
          #{d[:outro]}
        </article>
        <aside class="aside">
          <div class="aside__box"><h3>¿Te identificas con estas señales?</h3><p>Una valoración especializada aclara qué tienes y qué necesitas.</p>#{btn_wa("Agenda tu valoración", msg)}<ul class="aside__info"><li>#{icon(:pin)}<a href="#{MAPS}" target="_blank" rel="noopener">#{ADDRESS}, Bogotá</a></li><li>#{icon(:clock)}<span>#{HORARIO}</span></li><li>#{icon(:phone)}<a href="tel:#{TEL}">#{TEL_DISPLAY}</a></li></ul></div>
          <div class="aside__box"><h3>Tratamientos</h3><ul class="aside__list">#{t[:subs].map { |s, n| %(<li><a href="#{s}/">#{n} #{icon(:arrow)}</a></li>) }.join}</ul></div>
        </aside>
      </div>
    </section>
    #{results_section(c, d[:results], d[:res_title], "Pacientes reales de Lympha que nos autorizaron a compartir su proceso.")}
    <section class="sec sec--dark">
      <div class="wrap">
        <div class="shead rv"><h2>Tratamientos de <em class="s">#{t[:name].downcase}</em></h2></div>
        <ul class="rows rv">#{t[:subs].map { |s, n| %(<li><a href="#{s}/"><h3>#{n}</h3><p>#{SUB_SHORT[s]}</p><span class="arr">#{icon(:arrow)}</span></a></li>) }.join}</ul>
      </div>
    </section>
    #{cta(c)}
  HTML
end

# =====================================================================
# SERVICIOS (tercer nivel)
# =====================================================================
SERV = {
  ["lipedema", "tratamiento-conservador"] => {
    title: "Tratamiento conservador del lipedema en Bogotá · Lympha",
    desc: "Tratamiento conservador del lipedema en Bogotá: compresión, ejercicio, fisioterapia y manejo del dolor con un plan personalizado. Agenda tu valoración en Lympha.",
    h1: %(Tratamiento conservador <em class="s">del lipedema</em>),
    lead: "La base de todo tratamiento del lipedema, con o sin cirugía.",
    img: "assets/img/fisioterapeuta-consultorio.jpg",
    body: <<~P,
      <h2>¿En qué consiste?</h2>
      <p>Es el conjunto de medidas que alivian los síntomas del lipedema, frenan su progresión y mejoran la calidad de vida. Se diseña después de la valoración, según el estadio y las necesidades de cada paciente.</p>
      <ul>
        <li><strong>Compresión</strong> con prendas adecuadas a tu medida y momento.</li>
        <li><strong>Ejercicio y movimiento</strong> que activa la bomba muscular y mejora la circulación.</li>
        <li><strong>Fisioterapia especializada</strong> en linfología.</li>
        <li><strong>Manejo del dolor</strong> y de la sensación de pesadez.</li>
        <li><strong>Educación y autocuidado</strong> para sostener los resultados en casa.</li>
      </ul>
      <h2>¿Para quién es?</h2>
      <p>Para toda persona con diagnóstico de lipedema. También prepara el cuerpo antes de una cirugía y acompaña la recuperación después de ella, porque el tratamiento no empieza ni termina en una cirugía.</p>
    P
    more: <<~P,
      <h2>¿Qué puedes esperar?</h2>
      <p>El tratamiento conservador no elimina la grasa del lipedema, pero sí busca que vivas mejor con él:</p>
      <ul>
        <li>Menos dolor y sensación de pesadez en las piernas o los brazos.</li>
        <li>Menos inflamación y moretones.</li>
        <li>Más movilidad, fuerza y resistencia para tus actividades diarias.</li>
        <li>Herramientas para cuidarte en casa y frenar la progresión.</li>
      </ul>
      <h2>Cómo es el proceso</h2>
      <ol>
        <li><strong>Valoración:</strong> confirmamos el diagnóstico y el estadio.</li>
        <li><strong>Plan personalizado:</strong> definimos la compresión, el ejercicio y la frecuencia de las sesiones de fisioterapia.</li>
        <li><strong>Sesiones y educación:</strong> trabajas con el fisioterapeuta y aprendes qué hacer en casa.</li>
        <li><strong>Controles:</strong> revisamos tus síntomas y ajustamos el plan.</li>
      </ol>
      <h2>Alimentación y lipedema</h2>
      <p>Una alimentación saludable ayuda a controlar el peso general y la inflamación, pero la grasa del lipedema no desaparece con dietas. Por eso no se trata de "comer menos", sino de un plan integral.</p>
    P
    results: LIPE_RES,
    res_title: %(Resultados en <em class="s">lipedema</em>),
    res_sub: "El manejo conservador acompaña a nuestras pacientes antes y después de la cirugía.",
    faq: [["¿El ejercicio ayuda con el lipedema?", "Sí. El ejercicio no elimina la grasa del lipedema, pero mejora la circulación, la fuerza y la movilidad y ayuda a controlar los síntomas. Lo ideal es un plan guiado por un fisioterapeuta."], ["¿Debo usar compresión todos los días?", "Depende de tu caso. El especialista te indicará el tipo de prenda y el tiempo de uso."], ["¿Qué ejercicios son mejores?", "En general se recomiendan actividades de bajo impacto que activan la musculatura de las piernas, como caminar, nadar, el ejercicio en agua o la bicicleta. El fisioterapeuta ajusta el plan a tu estadio y a tus síntomas."], ["¿Cuánto dura el tratamiento conservador?", "El lipedema es una condición crónica, así que el autocuidado se mantiene en el tiempo. La frecuencia de las sesiones se ajusta según tu evolución."], ["¿Puedo hacerlo si ya me operé?", "Sí. Después de la cirugía el manejo conservador ayuda a la recuperación y a mantener los resultados."]],
  },
  ["lipedema", "cirugia-de-lipedema"] => {
    title: "Cirugía de lipedema en Bogotá · Valoración y control · Lympha",
    desc: "Cirugía de lipedema en Bogotá con cirujanos plásticos especializados: valoración, preparación, control postoperatorio y resultados reales. Agenda tu valoración en Lympha.",
    h1: %(Cirugía de <em class="s">lipedema</em>),
    lead: "En algunos casos, puede considerarse una cirugía especializada para reducir el tejido adiposo afectado por el lipedema.",
    img: "assets/img/resultado-lipedema-lateral.jpg",
    body: <<~P,
      <h2>¿Cuándo se considera la cirugía?</h2>
      <p>No todas las pacientes necesitan cirugía, pero todas necesitan una valoración correcta. La cirugía se considera según el estadio del lipedema, los síntomas, la respuesta al tratamiento conservador y el estado general de salud. La decisión se toma con el equipo médico, con información clara sobre beneficios, riesgos y cuidados.</p>
      <h2>Tu seguridad primero</h2>
      <p>La cirugía la realizan cirujanos plásticos especializados en lipedema y forma parte de un plan integral: preparación antes del procedimiento, compresión y fisioterapia después, y controles periódicos.</p>
      <h2>Control postoperatorio</h2>
      <p>Hacemos seguimiento cercano de la recuperación, incluida la prueba de la bota como parte del control de la cirugía de lipedema, y retomamos el manejo conservador para mantener los resultados.</p>
    P
    more: <<~P,
      <h2>¿En qué consiste?</h2>
      <p>Es una liposucción especializada para lipedema, realizada con técnicas que buscan retirar el tejido graso enfermo cuidando los vasos linfáticos. Según la cantidad de zonas afectadas, el cirujano puede planear el tratamiento en uno o varios tiempos quirúrgicos.</p>
      <h2>Antes, durante y después</h2>
      <ol>
        <li><strong>Valoración con el cirujano:</strong> estadio, zonas afectadas, exámenes y expectativas.</li>
        <li><strong>Preparación:</strong> compresión, fisioterapia y recomendaciones previas al procedimiento.</li>
        <li><strong>Cirugía:</strong> realizada por cirujanos plásticos especializados en lipedema.</li>
        <li><strong>Recuperación:</strong> prenda de compresión, drenaje linfático y fisioterapia postoperatoria, con controles periódicos.</li>
      </ol>
      <h2>Beneficios que buscamos</h2>
      <ul>
        <li>Menos dolor y pesadez.</li>
        <li>Mejor movilidad y menos roce entre las piernas.</li>
        <li>Mejor proporción del cuerpo y calidad de vida.</li>
      </ul>
    P
    results: LIPE_RES,
    res_title: %(Resultados de <em class="s">cirugía de lipedema</em>),
    res_sub: "Pacientes de Lympha antes y después de la cirugía.",
    faq: [["¿La cirugía cura el lipedema?", "La cirugía reduce el tejido afectado y puede aliviar el dolor y mejorar la movilidad, pero el lipedema es una condición crónica. Por eso el manejo conservador continúa después del procedimiento."], ["¿Cómo sé si soy candidata?", "Solo una valoración especializada puede determinarlo. Escríbenos para agendarla."], ["¿Es lo mismo que una liposucción estética?", "No. La cirugía de lipedema busca tratar una enfermedad: retira tejido graso enfermo con técnicas que cuidan el sistema linfático, y forma parte de un plan con manejo antes y después."], ["¿Cuánto dura la recuperación?", "Depende de las zonas tratadas y de cada paciente. El cirujano te explica los tiempos en la valoración; la compresión y la fisioterapia son parte de la recuperación."], ["¿Puede necesitarse más de una cirugía?", "Sí, en algunos casos el tratamiento se divide en varios tiempos según las zonas afectadas."]],
  },
  ["linfedema", "terapia-descongestiva-compleja"] => {
    title: "Terapia descongestiva compleja para linfedema en Bogotá · Lympha",
    desc: "Terapia descongestiva compleja para linfedema de brazos y piernas en Bogotá: vendaje, compresión, ejercicio y drenaje linfático. Mira resultados y agenda tu valoración.",
    h1: %(Terapia descongestiva <em class="s">compleja</em>),
    lead: "El tratamiento conservador de referencia para el linfedema.",
    img: "assets/img/resultado-linfedema-brazo.jpg",
    body: <<~P,
      <h2>Los componentes de la terapia</h2>
      <ul>
        <li><strong>Compresión terapéutica:</strong> vendaje multicapa y prendas de compresión para reducir y mantener el volumen.</li>
        <li><strong>Ejercicio terapéutico:</strong> movimientos que, con la compresión, favorecen el retorno de la linfa.</li>
        <li><strong>Cuidado de la piel:</strong> hidratación y prevención de infecciones.</li>
        <li><strong>Educación y autocuidado:</strong> lo que debes hacer en casa para sostener lo logrado.</li>
        <li><strong>Drenaje linfático manual</strong> según indicación.</li>
      </ul>
      <h2>¿Cómo funciona?</h2>
      <p>Se trabaja en dos fases: una fase intensiva, con sesiones frecuentes para reducir la hinchazón, y una fase de mantenimiento, en la que el autocuidado y la compresión conservan los resultados. El número de sesiones depende de cada caso; en el resultado que ves en esta página, la paciente realizó una terapia descongestiva completa de seis sesiones.</p>
    P
    more: <<~P,
      <h2>¿Para quién está indicada?</h2>
      <ul>
        <li>Personas con linfedema primario o secundario en brazos, piernas u otras zonas.</li>
        <li>Pacientes con linfedema después de cirugía o radioterapia por cáncer.</li>
        <li>Personas con lipedema que también tienen compromiso linfático (lipolinfedema).</li>
      </ul>
      <p>En la valoración también descartamos situaciones en las que no se debe iniciar, como una infección activa de la piel o una trombosis reciente.</p>
      <h2>Las dos fases</h2>
      <ul>
        <li><strong>Fase intensiva:</strong> sesiones frecuentes con vendaje multicapa para reducir el volumen lo más posible.</li>
        <li><strong>Fase de mantenimiento:</strong> prenda de compresión a la medida, ejercicios y autocuidado para conservar lo logrado, con controles periódicos.</li>
      </ul>
    P
    results: LINF_RES,
    res_title: %(Resultados en <em class="s">linfedema</em>),
    res_sub: "Casos de pacientes de Lympha con linfedema de brazos y piernas.",
    faq: [["¿Cuántas sesiones necesito?", "Depende del estadio y de la extremidad afectada. Lo definimos después de la valoración."], ["¿Puedo hacer la terapia después de un tratamiento de cáncer?", "Sí, con el aval de tu equipo tratante. Es una de las indicaciones más frecuentes."], ["¿El vendaje es incómodo?", "Se siente firme, pero no debe doler ni causar hormigueo. Si pasa, avisa al fisioterapeuta para ajustarlo."], ["¿Tendré que usar compresión siempre?", "En la fase de mantenimiento la compresión suele ser parte del día a día. El especialista te indica el tipo de prenda y cuándo usarla."]],
  },
  ["linfedema", "drenaje-linfatico-manual"] => {
    title: "Drenaje linfático manual terapéutico en Bogotá · Lympha",
    desc: "Drenaje linfático manual terapéutico en Bogotá, por fisioterapeutas especializados en linfología: linfedema, lipedema y postoperatorio. Agenda tu cita por WhatsApp.",
    h1: %(Drenaje linfático <em class="s">manual</em>),
    lead: "Una técnica suave que estimula la circulación linfática. No reemplaza la compresión ni el ejercicio.",
    img: "assets/img/resultado-drenaje-oncologico-cuello.jpg",
    body: <<~P,
      <h2>¿Qué es?</h2>
      <p>El drenaje linfático manual es una técnica de movimientos suaves y rítmicos que ayuda a dirigir la linfa hacia zonas que drenan mejor. Lo realizan fisioterapeutas especializados en linfología.</p>
      <h2>¿Cuándo se indica?</h2>
      <ul>
        <li>Dentro de la terapia descongestiva compleja para el linfedema.</li>
        <li>Para la inflamación después de una cirugía.</li>
        <li>Tras cirugía y radioterapia por cáncer, con el aval de tu médico.</li>
        <li>Como apoyo en el manejo del lipedema.</li>
      </ul>
      <h2>Una herramienta, no el tratamiento completo</h2>
      <p>El drenaje funciona mejor combinado con compresión, ejercicio y autocuidado. Por eso lo indicamos según cada caso y dentro de un plan, no como sesiones aisladas.</p>
    P
    more: <<~P,
      <h2>Drenaje terapéutico, no estético</h2>
      <p>El drenaje que hacemos en Lympha lo realizan fisioterapeutas formados en linfología, con una indicación clínica y un objetivo claro. Antes de empezar revisamos tu historia para descartar situaciones en las que no se recomienda, como infecciones activas o una trombosis reciente.</p>
      <h2>Qué puedes esperar en una sesión</h2>
      <ul>
        <li>Movimientos lentos y suaves, sin presión fuerte.</li>
        <li>Trabajo de las zonas que drenan mejor antes de la zona hinchada.</li>
        <li>Indicaciones de compresión, ejercicio y cuidado de la piel para continuar en casa.</li>
      </ul>
    P
    results: ONCO_RES,
    res_title: %(Resultados con <em class="s">drenaje y terapia</em>),
    res_sub: "El drenaje fue parte del plan de tratamiento en estos casos.",
    faq: [["¿Duele?", "No. Es una técnica suave; no debe generar dolor."], ["¿Sirve el drenaje para la celulitis?", "La celulitis es un cambio estético de la piel. El drenaje que hacemos tiene un objetivo terapéutico y se indica tras una valoración."], ["¿Sirve después de una cirugía de lipedema?", "Sí, el drenaje suele formar parte de la recuperación, junto con la compresión y la fisioterapia, según indique el cirujano."], ["¿Cuántas sesiones necesito?", "Depende del motivo de consulta y de tu evolución. Lo definimos en la valoración."]],
  },
  ["rehabilitacion-oncologica", "fisioterapia-oncologica"] => {
    title: "Fisioterapia oncológica en Bogotá · Lympha",
    desc: "Fisioterapia oncológica en Bogotá después del cáncer de mama y otros tumores: movilidad del hombro, fuerza, dolor, fatiga y prevención del linfedema. Agenda tu cita.",
    h1: %(Fisioterapia <em class="s">oncológica</em>),
    lead: "Mejora la movilidad del hombro, recupera la fuerza y función del brazo, reduce el dolor y la fatiga.",
    img: "assets/img/rehabilitacion-oncologica-fisioterapeuta.jpg",
    body: <<~P,
      <h2>¿Para quién es?</h2>
      <p>Para personas que están en tratamiento oncológico o que ya lo terminaron y tienen secuelas físicas: después de una cirugía de mama, de la extracción de ganglios, de radioterapia o de cirugías de cabeza y cuello, entre otras.</p>
      <h2>Objetivos del tratamiento</h2>
      <ul>
        <li>Recuperar la movilidad del hombro y del cuello.</li>
        <li>Recuperar la fuerza y la función del brazo.</li>
        <li>Reducir el dolor, la fatiga y la inflamación.</li>
        <li>Prevenir, detectar a tiempo y tratar el linfedema.</li>
      </ul>
      <h2>Trabajo en equipo</h2>
      <p>Coordinamos con tu oncólogo o cirujano y adaptamos cada sesión al momento de tu tratamiento, cuidando también el bienestar emocional durante la recuperación.</p>
    P
    more: <<~P,
      <h2>Qué hacemos en las sesiones</h2>
      <ul>
        <li>Ejercicio terapéutico para recuperar el movimiento y la fuerza.</li>
        <li>Movilización y cuidado de las cicatrices.</li>
        <li>Manejo de la sensación de "cuerdas" en la axila (síndrome de red axilar).</li>
        <li>Drenaje linfático y compresión cuando hay linfedema.</li>
        <li>Educación para prevenir el linfedema y cuidar la extremidad en tu día a día.</li>
      </ul>
    P
    results: ONCO_RES,
    res_title: %(Resultados en <em class="s">rehabilitación oncológica</em>),
    res_sub: "Pacientes que recuperaron movilidad y redujeron la inflamación con nuestro acompañamiento.",
    faq: [["¿Cuándo puedo empezar?", "Depende del tratamiento que recibiste. En muchos casos se puede iniciar pronto, con el aval de tu equipo tratante."], ["¿La fisioterapia previene el linfedema?", "Ayuda a detectarlo temprano y a reducir el riesgo con ejercicio, educación y seguimiento."], ["¿Puedo hacer ejercicio durante la quimioterapia o la radioterapia?", "En muchos casos sí, adaptado a cómo te sientes y con el aval de tu oncólogo. El ejercicio guiado ayuda a reducir la fatiga."], ["¿Atienden otros tipos de cáncer además del de mama?", "Sí. También acompañamos a pacientes tras cirugías de cabeza y cuello, ginecológicas y otras, especialmente cuando hay inflamación o linfedema."]],
  },
}

SERV.each do |(cat, slug), d|
  t = TRAT.find { |x| x[:slug] == cat }
  name = t[:subs].find { |s, _| s == slug }[1]
  path = "tratamientos/#{cat}/#{slug}/"
  msg = "Hola Lympha, quiero agendar una valoración para #{name.downcase}."
  ttype = slug.start_with?("cirugia") ? "MedicalProcedure" : "MedicalTherapy"
  page path, title: d[:title], desc: d[:desc], img: d[:img], faq: d[:faq], wa: msg, topic: [ttype, name], body: ->(c) { <<~HTML }
    #{phead(c, crumbs: [["Inicio", ""], ["Tratamientos", "tratamientos/"], [t[:name], "tratamientos/#{cat}/"], [name, nil]], h1: d[:h1], lead: d[:lead], img: (d[:img] =~ /resultado/ ? nil : d[:img]), book: msg)}
    <section class="sec">
      <div class="wrap layout-aside">
        <article class="prose rv">
          #{d[:body]}
          #{d[:more]}
          <h2>Preguntas frecuentes</h2>
          #{faq(d[:faq])}
        </article>
        <aside class="aside">
          <div class="aside__img"><img src="#{rel(c)}#{d[:img]}" alt="#{name} en Lympha, Bogotá" loading="lazy" decoding="async"></div>
          <div class="aside__box"><h3>Agenda tu valoración</h3><p>Escríbenos por WhatsApp y te contamos disponibilidad.</p>#{btn_wa("Escribir por WhatsApp", msg)}<ul class="aside__info"><li>#{icon(:pin)}<a href="#{MAPS}" target="_blank" rel="noopener">#{ADDRESS}, Bogotá</a></li><li>#{icon(:clock)}<span>#{HORARIO}</span></li><li>#{icon(:phone)}<a href="tel:#{TEL}">#{TEL_DISPLAY}</a></li></ul></div>
          <div class="aside__box"><h3>#{t[:name]}</h3><ul class="aside__list">#{t[:subs].map { |s, n| s == slug ? %(<li><a href="./" aria-current="page">#{n}</a></li>) : %(<li><a href="../#{s}/">#{n} #{icon(:arrow)}</a></li>) }.join}<li><a href="../">Sobre el #{t[:name].downcase} #{icon(:arrow)}</a></li></ul></div>
        </aside>
      </div>
    </section>
    #{results_section(c, d[:results], d[:res_title], d[:res_sub])}
    #{cta(c)}
  HTML
end

# =====================================================================
# RESULTADOS
# =====================================================================
page "resultados/", title: "Resultados antes y después · Lipedema y linfedema · Lympha",
  desc: "Fotografías reales de pacientes de Lympha antes y después del tratamiento de lipedema, linfedema y rehabilitación oncológica en Bogotá.",
  img: "assets/img/resultado-lipedema-frontal.jpg",
  body: ->(c) { <<~HTML }
  #{phead(c, crumbs: [["Inicio", ""], ["Resultados", nil]], h1: %(Resultados <em class="s">reales</em>), lead: "Pacientes de Lympha que nos autorizaron a compartir su proceso. Cada caso es único.")}
  <section class="sec">
    <div class="wrap">
      <div class="ba-grid">#{RESULTS.map { |r| result(c, *r) }.join}</div>
      <p class="note">#{NOTE}</p>
    </div>
  </section>
  <section class="sec sec--mist">
    <div class="wrap split">
      <div class="rv">
        <h2>Historias que también <em class="s">se cuentan en video</em></h2>
        <p class="lead">Nuestras pacientes comparten su experiencia con el lipedema y el linfedema en nuestro Instagram.</p>
        <div class="btn-row">#{btn("Ver testimonios en Instagram", IG, "", ext: true)}</div>
      </div>
      <div class="split__media rv"><img src="#{rel(c)}assets/img/acompanamiento-paciente.jpg" alt="Profesional de Lympha junto a una paciente" loading="lazy" style="object-position:50% 30%"></div>
    </div>
  </section>
  #{cta(c, %(Tu proceso también <em class="s">puede empezar hoy</em>))}
  HTML

# =====================================================================
# NOSOTROS
# =====================================================================
page "nosotros/", title: "Nosotros · Equipo especializado en lipedema y linfedema · Lympha",
  desc: "Lympha reúne fisioterapeutas especializados en linfología, cirujanos plásticos especializados en lipedema y médicos en un mismo plan de tratamiento en Bogotá.",
  img: "assets/img/equipo-lympha.jpg",
  body: ->(c) { <<~HTML }
  #{phead(c, crumbs: [["Inicio", ""], ["Nosotros", nil]], h1: %(Mejoramos tu <em class="s">calidad de vida</em>), lead: "Somos un centro especializado en lipedema y linfedema, con tratamiento integral de enfermedades linfáticas y rehabilitación oncológica.", img: "assets/img/equipo-lympha.jpg")}
  <section class="sec">
    <div class="wrap split">
      <div class="split__media rv"><img src="#{rel(c)}assets/img/equipo-lympha.jpg" alt="Equipo de Lympha en la recepción del consultorio en Bogotá" loading="lazy" style="object-position:50% 60%"></div>
      <div class="rv">
        <h2>Por qué existe <em class="s">Lympha</em></h2>
        <p class="lead">Porque demasiadas personas viven años con dolor, pesadez e hinchazón sin un diagnóstico, escuchando que es sobrepeso o que es normal.</p>
        <p>Creamos un lugar donde el lipedema y el linfedema se toman en serio: con diagnóstico especializado, información clara y un tratamiento que acompaña cada etapa. No tienes que vivirlo sola.</p>
      </div>
    </div>
  </section>
  <section class="sec sec--mist">
    <div class="wrap">
      <div class="shead rv"><h2>Un equipo <em class="s">interdisciplinario</em></h2><p>Cada especialista aporta una parte del plan.</p></div>
      <ol class="steps rv" style="grid-template-columns:repeat(3,1fr)">
        <li><b>#{icon(:hands)}</b><h3>Fisioterapeutas especializados en linfología</h3><p>Terapia descongestiva, drenaje linfático manual, compresión y ejercicio terapéutico.</p></li>
        <li><b>#{icon(:shield)}</b><h3>Cirujanos plásticos especializados en lipedema</h3><p>Valoración quirúrgica y cirugía cuando está indicada, con control posterior.</p></li>
        <li><b>#{icon(:steth)}</b><h3>Médicos internistas o linfólogos</h3><p>Diagnóstico, seguimiento clínico y manejo integral.</p></li>
      </ol>
    </div>
  </section>
  <section class="sec">
    <div class="wrap">
      <div class="shead rv"><h2>Quienes te <em class="s">atienden</em></h2><p>Nombres y credenciales en confirmación con el equipo.</p></div>
      <div class="ba-grid">
        <figure class="ba rv"><div class="ba__stage" style="--ar:4/5"><img src="#{rel(c)}assets/img/especialista-lympha.jpg" alt="Especialista en linfedema y lipedema de Lympha" loading="lazy" style="object-position:50% 15%"></div><figcaption><span class="pend">PENDIENTE: nombre</span> Especialista en linfedema y lipedema<span>Consulta y valoración especializada</span></figcaption></figure>
        <figure class="ba rv"><div class="ba__stage" style="--ar:4/5"><img src="#{rel(c)}assets/img/rehabilitacion-oncologica-fisioterapeuta.jpg" alt="Profesional de rehabilitación oncológica de Lympha" loading="lazy" style="object-position:50% 12%"></div><figcaption><span class="pend">PENDIENTE: nombre</span> Rehabilitación oncológica<span>Fisioterapia especializada</span></figcaption></figure>
        <figure class="ba rv"><div class="ba__stage" style="--ar:4/5"><img src="#{rel(c)}assets/img/fisioterapeuta-consultorio.jpg" alt="Fisioterapeuta de Lympha en el consultorio" loading="lazy" style="object-position:50% 20%"></div><figcaption><span class="pend">PENDIENTE: nombre</span> Fisioterapia<span>Ejercicio terapéutico y lipedema</span></figcaption></figure>
      </div>
    </div>
  </section>
  #{cta(c)}
  HTML

# =====================================================================
# CONTACTO
# =====================================================================
page "contacto/", title: "Contacto y citas · Lympha Bogotá · Calle 127",
  desc: "Agenda tu valoración en Lympha: Av. Calle 127 # 20-16, Consultorio 210, Bogotá. WhatsApp y teléfono 324 233 4464.",
  schema: SCHEMA_ORG,
  body: ->(c) { <<~HTML }
  #{phead(c, crumbs: [["Inicio", ""], ["Contacto", nil]], h1: %(Agenda tu <em class="s">valoración</em>), lead: "Escríbenos por WhatsApp y te respondemos con la disponibilidad y lo que necesitas para tu primera consulta.")}
  <section class="sec">
    <div class="wrap contact-grid">
      <div class="rv">
        <h2>Hablemos</h2>
        <p class="lead">La forma más rápida de agendar es por WhatsApp.</p>
        <div class="btn-row">#{btn_wa("Escribir por WhatsApp")}<a class="btn btn--ghost on-light" href="tel:#{TEL}">Llamar</a></div>
        <dl class="dl" style="margin-top:40px">
          <div><dt>WhatsApp y teléfono</dt><dd><a href="tel:#{TEL}">#{TEL_DISPLAY}</a></dd></div>
          <div><dt>Dirección</dt><dd><a href="#{MAPS}" target="_blank" rel="noopener">#{ADDRESS}<br>#{CITY}</a></dd></div>
          <div><dt>Horario</dt><dd>#{HORARIO}</dd></div>
          <div><dt>Instagram</dt><dd><a href="#{IG}" target="_blank" rel="noopener">@lympha.colombia</a></dd></div>
        </dl>
      </div>
      <div class="rv">
        <div class="split__media" style="aspect-ratio:4/3.4"><iframe title="Mapa de Lympha en Bogotá" src="https://www.google.com/maps?q=Av.+Calle+127+%2320-16,+Bogot%C3%A1&output=embed" style="width:100%;height:100%;border:0" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe></div>
      </div>
    </div>
  </section>
  HTML

# =====================================================================
# 404
# =====================================================================
page "404.html", title: "Página no encontrada · Lympha", desc: "La página que buscas no existe.", body: ->(c) { <<~HTML }
  #{phead(c, crumbs: [["Inicio", "/"], ["404", nil]], h1: %(Esta página <em class="s">no existe</em>), lead: "Puede que el enlace haya cambiado. Vuelve al inicio o escríbenos.")}
  <section class="sec"><div class="wrap"><div class="btn-row">#{btn("Ir al inicio", "/")}#{btn_wa("Escribir por WhatsApp", nil, "")}</div></div></section>
  HTML

# ---------- Escribir ----------
FileUtils.rm_rf(OUT)
FileUtils.mkdir_p(File.join(OUT, "assets/css"))
FileUtils.mkdir_p(File.join(OUT, "assets/js"))
FileUtils.cp(File.join(ROOT, "src/styles.css"), File.join(OUT, "assets/css/styles.css"))
FileUtils.cp(File.join(ROOT, "src/main.js"), File.join(OUT, "assets/js/main.js"))
FileUtils.cp_r(File.join(ROOT, "assets/brand"), File.join(OUT, "assets/brand"))
FileUtils.cp_r(File.join(ROOT, "assets/img"), File.join(OUT, "assets/img"))
FileUtils.cp_r(File.join(ROOT, "assets/fonts"), File.join(OUT, "assets/fonts"))

# Fotos livianas: versión WebP (y una de 640 px para celular) cuando existe junto a la JPG
def responsive_imgs(html)
  html.gsub(/<img\b[^>]*>/) do |tag|
    m = tag.match(/src="([^"]*assets\/img\/([^"\/]+))\.jpg"/)
    next tag unless m && !tag.include?("srcset")
    pre, name = m[1], m[2]
    full = File.join(ROOT, "assets/img/#{name}.webp")
    next tag unless File.exist?(full)
    w, = img_size("assets/img/#{name}.jpg")
    set = []
    set << "#{pre}-640.webp 640w" if File.exist?(File.join(ROOT, "assets/img/#{name}-640.webp"))
    set << "#{pre}.webp #{w}w"
    sizes = tag.include?('class="bg"') ? "100vw" : "(max-width: 760px) 100vw, 640px"
    tag.sub("<img ", %(<img srcset="#{set.join(", ")}" sizes="#{sizes}" ))
  end
end

$pages.each do |p|
  file = p[:path].end_with?(".html") ? File.join(OUT, p[:path]) : File.join(OUT, p[:path], "index.html")
  FileUtils.mkdir_p(File.dirname(file))
  html = responsive_imgs(layout(p).gsub(/^\s+$\n/, ""))
  File.write(file, html)
end

today = Time.now.strftime("%Y-%m-%d")
urls = $pages.reject { |p| p[:path].end_with?(".html") }.map { |p|
  pr = p[:path] == "" ? "1.0" : (p[:path].count("/") == 1 ? "0.8" : "0.7")
  "<url><loc>#{BASE}/#{p[:path]}</loc><lastmod>#{today}</lastmod><priority>#{pr}</priority></url>" }.join("\n")
File.write(File.join(OUT, "sitemap.xml"), %(<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n#{urls}\n</urlset>\n))
File.write(File.join(OUT, "robots.txt"), "User-agent: *\nAllow: /\nSitemap: #{BASE}/sitemap.xml\n")
File.write(File.join(OUT, ".nojekyll"), "")
host = BASE.sub(%r{https?://}, "")
File.write(File.join(OUT, "CNAME"), host + "\n") unless host.include?("github.io")
puts "Listo: #{$pages.size} páginas en sitio/"
