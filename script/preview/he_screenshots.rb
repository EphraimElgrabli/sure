# Fork-only helper, never part of a pull request. Captures Hebrew screens with demo data.
require "selenium-webdriver"
require "fileutils"
require "json"

BASE = "http://localhost:3000"
OUT = "tmp/he-shots"
FileUtils.mkdir_p(OUT)

def driver_for(width, height)
  options = Selenium::WebDriver::Chrome::Options.new
  [ "--headless=new", "--no-sandbox", "--disable-dev-shm-usage", "--lang=he-IL", "--hide-scrollbars",
    "--window-size=#{width},#{height}" ].each { |a| options.add_argument(a) }
  options.add_preference("intl.accept_languages", "he-IL,he")
  options.logging_prefs = { browser: "ALL" }
  d = Selenium::WebDriver.for(:chrome, options: options)
  d.execute_cdp("Emulation.setDeviceMetricsOverride", width: width, height: height, deviceScaleFactor: 1, mobile: width < 600)
  d
end

AUDIT_JS = <<~JS
  const out = { dir: document.documentElement.dir, lang: document.documentElement.lang,
    overflow: document.documentElement.scrollWidth - document.documentElement.clientWidth, english: [], missing: [] };
  const walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
  const seen = new Set();
  let node;
  while ((node = walker.nextNode())) {
    const el = node.parentElement, text = node.textContent.trim();
    if (!el || el.closest("script,style,template,.profiler-results") || !el.checkVisibility()) continue;
    if (/[A-Za-z]{3,}/.test(text) && !/[\\u0590-\\u05FF]/.test(text)) seen.add(text.slice(0, 100));
  }
  for (const el of document.querySelectorAll("[placeholder],[title],[aria-label]")) {
    for (const a of ["placeholder", "title", "aria-label"]) {
      const v = el.getAttribute(a);
      if (v && /[A-Za-z]{3,}/.test(v) && !/[\\u0590-\\u05FF]/.test(v)) seen.add(`[${a}] ${v.slice(0, 100)}`);
    }
  }
  out.english = [...seen];
  out.missing = [...document.querySelectorAll(".translation_missing")].map((e) => e.getAttribute("title")).slice(0, 30);
  return out;
JS

report = {}

def capture(d, name, path, report)
  d.navigate.to(BASE + path) if path
  sleep 3
  d.execute_script("document.querySelectorAll('.profiler-results').forEach((e) => e.remove())")
  w = d.execute_script("return window.innerWidth")
  h = [ [ d.execute_script("return Math.max(document.documentElement.scrollHeight, ...[...document.querySelectorAll('main, main *, dialog[open], dialog[open] *')].filter((e) => e.scrollHeight > e.clientHeight + 20 && getComputedStyle(e).overflowY !== 'visible').map((e) => e.scrollHeight + 300))"), 900 ].max, 7000 ].min
  d.execute_cdp("Emulation.setDeviceMetricsOverride", width: w, height: h, deviceScaleFactor: 1, mobile: w < 600)
  sleep 1
  d.save_screenshot("#{OUT}/#{name}.png")
  d.execute_cdp("Emulation.setDeviceMetricsOverride", width: w, height: (w < 600 ? 844 : 1000), deviceScaleFactor: 1, mobile: w < 600)
  data = d.execute_script(AUDIT_JS)
  data["path"] = d.current_url.sub(BASE, "")
  data["title"] = d.title
  data["console"] = d.logs.get(:browser).map(&:message).grep_v(/favicon|livereload/i).first(8)
  report[name] = data
  puts "#{name}: dir=#{data["dir"]} overflow=#{data["overflow"]} path=#{data["path"]} title=#{data["title"]}"
rescue => e
  report[name] = { "error" => "#{e.class}: #{e.message[0, 300]}" }
  puts "#{name}: #{report[name]["error"]}"
end

def sign_in(d)
  d.navigate.to("#{BASE}/sessions/new")
  sleep 3
  form = d.find_element(css: "form[action$='/sessions']")
  { "input[type='email']" => "user@example.com", "input[type='password']" => "Password1!" }.each do |css, value|
    field = form.find_elements(css: css).find(&:displayed?) || form.find_element(css: css)
    d.execute_script("arguments[0].value = arguments[1]", field, value)
  end
  d.execute_script("arguments[0].requestSubmit()", form)
  sleep 5
  puts "signed in, now at #{d.current_url}"
end

ids = JSON.parse(File.read("tmp/he-ids.json"))

pages = {
  "dashboard" => "/",
  "transactions" => "/transactions",
  "transaction-new" => "/transactions/new",
  "accounts" => "/accounts",
  "account-new" => "/accounts/new",
  "budget" => "/budgets",
  "reports" => "/reports",
  "goals" => "/goals",
  "bills" => "/bills",
  "insights" => "/insights",
  "categories" => "/categories",
  "tags" => "/tags",
  "merchants" => "/family_merchants",
  "rules" => "/rules",
  "rule-new" => "/rules/new?resource_type=transaction",
  "imports-new" => "/imports/new",
  "settings-profile" => "/settings/profile",
  "settings-preferences" => "/settings/preferences",
  "settings-appearance" => "/settings/appearance",
  "settings-security" => "/settings/security",
  "settings-providers" => "/settings/providers",
  "settings-api-keys" => "/settings/api_keys",
  "settings-api-key-new" => "/settings/api_keys/new",
  "settings-hosting" => "/settings/hosting",
  "settings-ai-prompts" => "/settings/ai_prompts",
  "settings-classifier" => "/settings/classifier",
  "settings-llm-usage" => "/settings/llm_usage",
  "settings-guides" => "/settings/guides",
  "settings-mcp" => "/settings/mcp",
  "settings-payment" => "/settings/payment",
  "settings-debug" => "/settings/debug",
  "settings-background-jobs" => "/settings/background_jobs",
  "sync-schedule" => "/sync_schedule/edit",
  "admin-users" => "/admin/users",
  "admin-sso" => "/admin/sso_providers",
  "admin-system-health" => "/admin/system_health",
  "imports" => "/imports",
  "family-exports" => "/family_exports",
  "family-export-new" => "/family_exports/new",
  "account-statements" => "/account_statements",
  "recurring" => "/recurring_transactions",
  "recurring-new" => "/recurring_transactions/new",
  "auto-matches" => "/auto_matches",
  "holdings" => "/holdings",
  "category-new" => "/categories/new",
  "tag-new" => "/tags/new",
  "merchant-new" => "/family_merchants/new",
  "transfer-new" => "/transfers/new",
  "goal-new" => "/goals/new",
  "chats" => "/chats",
  "changelog" => "/changelog",
  "feedback" => "/feedback",
  "onboarding" => "/onboarding",
  "onboarding-preferences" => "/onboarding/preferences",
  "onboarding-tools" => "/onboarding/tools",
  "subscription" => "/subscription/upgrade",
  "property-new" => "/properties/new",
  "vehicle-new" => "/vehicles/new",
  "loan-new" => "/loans/new",
  "reports-print" => "/reports/print"
}
ids.each { |kind, id| pages["account-#{kind}"] = "/accounts/#{id}" }

def interact(d, name, path, report)
  d.navigate.to(BASE + path)
  sleep 3
  yield
  sleep 2
  capture(d, name, nil, report)
rescue => e
  puts "#{name}: #{e.class}: #{e.message[0, 200]}"
end

def click_first(d, css)
  all = d.find_elements(css: css); el = all.find(&:displayed?) || all.first or raise "nothing matches #{css}"
  d.execute_script("arguments[0].click()", el)
end

%w[he en].each do |locale|
  system("bin/rails", "runner", "User.update_all(locale: '#{locale}'); Family.update_all(locale: '#{locale}'); Rails.cache.clear", exception: true)
  prefix = locale == "he" ? "" : "en-"

  desktop = driver_for(1440, 1700)
  capture(desktop, "#{prefix}signed-out-login", "/sessions/new", report) if locale == "he"
  capture(desktop, "#{prefix}signed-out-register", "/registration/new", report) if locale == "he"
  capture(desktop, "#{prefix}signed-out-password-reset", "/password_reset/new", report) if locale == "he"
  sign_in(desktop)
  pages.each { |name, path| capture(desktop, "#{prefix}#{name}", path, report) }
  interact(desktop, "#{prefix}open-user-menu", "/", report) { click_first(desktop, "#user-menu button, button#user-menu, [data-testid='user-menu'] button") }
  interact(desktop, "#{prefix}open-transaction-drawer", "/transactions", report) { click_first(desktop, "a[data-turbo-frame='drawer']") }
  interact(desktop, "#{prefix}open-filter-menu", "/transactions", report) { click_first(desktop, "#transaction-filters-button") }
  interact(desktop, "#{prefix}open-row-menu", "/categories", report) { click_first(desktop, "main [data-DS--menu-target='button']") }
  interact(desktop, "#{prefix}open-account-form", "/accounts/new", report) do
    click_first(desktop, "dialog a[href*='depositor'], dialog a[href*='depository']")
    sleep 2
    desktop.find_elements(css: "dialog a[href*='new']").find(&:displayed?)&.then { |e| desktop.execute_script("arguments[0].click()", e) }
  end
  desktop.quit

  mobile = driver_for(390, 844)
  sign_in(mobile)
  %w[dashboard transactions accounts budget reports settings-preferences bills goals rules categories].each { |n| capture(mobile, "#{prefix}mobile-#{n}", pages[n], report) }
  mobile.quit
end

File.write("#{OUT}/report.json", JSON.pretty_generate(report))
