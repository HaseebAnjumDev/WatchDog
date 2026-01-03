$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$srcPath = Join-Path $root 'blog.html'
if (-not (Test-Path $srcPath)) {
  throw "Source file not found: $srcPath"
}

$src = Get-Content -Raw -Encoding UTF8 $srcPath

function Get-InnerText([string]$html) {
  return (($html -replace '<[^>]+>', ' ' -replace '\s+', ' ').Trim())
}

function HtmlAttrEncode([string]$text) {
  if ($null -eq $text) { return '' }
  return ($text -replace '&', '&amp;' -replace '"', '&quot;' -replace '<', '&lt;' -replace '>', '&gt;')
}

function Write-PostPage([int]$index, [string]$articleHtml) {
  $titleMatch = [regex]::Match($articleHtml, '(?s)<h2 class="post-title">(.*?)</h2>')
  $leadMatch  = [regex]::Match($articleHtml, '(?s)<p class="post-lead">(.*?)</p>')

  $title = Get-InnerText $titleMatch.Groups[1].Value
  if ([string]::IsNullOrWhiteSpace($title)) {
    $title = "WatchDog Blog Post $index"
  }

  $lead = Get-InnerText $leadMatch.Groups[1].Value
  $leadForMeta = $lead
    if ($leadForMeta.Length -gt 180) { $leadForMeta = $leadForMeta.Substring(0, 180).Trim() + '...' }

  # Make the footer button go back to blog index
  $articleHtml = $articleHtml -replace (' id="post-{0}"' -f $index), ''
  $articleHtml = $articleHtml -replace 'href="#toc"', 'href="blog.html"'
  $articleHtml = $articleHtml -replace '>Back to TOC<', '>Back to Blog<' 

  $metaDesc = HtmlAttrEncode $leadForMeta

  $out = @"
<!DOCTYPE html>
<html lang="en">
<head>

    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>$title | WatchDog Blog</title>
    <meta name="description" content="$metaDesc" />
    <meta name="robots" content="index, follow" />
    <link rel="canonical" href="https://watchdogsecurities.tech/$index.html" />

    <link rel="icon" type="image/svg+xml" 
    href="data:image/svg+xml;utf8,%3Csvg%20xmlns='http://www.w3.org/2000/svg'%20viewBox='0%200%2024%2024'%20fill='%232563eb'%3E%3Cpath%20d='M12%202L1%207v6c0%205%204%209%2011%209s11-4%2011-9V7L12%202z'/%3E%3C/svg%3E">

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Roboto:wght@400;500;700&family=Montserrat:wght@400;600;700&family=Merriweather:wght@400;700&display=swap" rel="stylesheet">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@7.1.0/css/all.min.css">

    <!-- Main CSS File -->
    <link rel="stylesheet" href="assets/css/styles.css">
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg shadow-sm fixed-top" aria-label="Main navigation">
        <div class="container">

            <a class="navbar-brand d-flex align-items-center gap-2" href="index.html" aria-current="page">
                <img src="data:image/svg+xml;utf8,%3Csvg%20xmlns='http://www.w3.org/2000/svg'%20viewBox='0%200%2024%2024'%20fill='%232563eb'%3E%3Cpath%20d='M12%202L1%207v6c0%205%204%209%2011%209s11-4%2011-9V7L12%202z'/%3E%3C/svg%3E"
                         width="40" height="40" class="d-inline-block align-text-top" alt="WatchDog Logo">
                <span class="brand-text">WatchDog</span>
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu"
                            aria-controls="navMenu" aria-expanded="false" aria-label="Toggle navigation">
                <span class="toggler-icon" aria-hidden="true">
                    <span></span><span></span><span></span>
                </span>
            </button>

            <div class="collapse navbar-collapse" id="navMenu">
                <ul class="navbar-nav ms-auto align-items-lg-center">
                    <li class="nav-item"><a class="nav-link" href="index.html#hero">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.html#features">Features</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.html#about">About</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.html#tech">Tech Stack</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.html#how-to-use">How to Use</a></li>
                    <li class="nav-item"><a class="nav-link active" href="blog.html" aria-current="page">Blog</a></li>
                    <li class="nav-item">
                        <a class="btn btn-primary nav-btn ms-3" href="index.html#download">Download</a>
                    </li>
                </ul>
            </div>

        </div>
    </nav>

    <header class="blog-hero">
        <div class="container">
            <span class="blog-kicker"><i class="bi bi-journal-text" aria-hidden="true"></i> WatchDog Blog</span>
            <h1 class="display-6 fw-bold mt-3 mb-2">$title</h1>
            <p class="lead text-muted mb-0">$lead</p>
        </div>
    </header>

    <main class="blog-main">
        <div class="container">
            <div class="blog-article-wrap">
$articleHtml
            </div>
        </div>
    </main>

    <!-- Back to Top Button -->
    <button id="backToTop" class="back-to-top" aria-label="Back to top">
        <i class="bi bi-arrow-bar-up"></i>
    </button>

    <!-- Footer -->
    <footer class="watchdog-footer text-light pt-5 pb-4">
        <div class="container">

            <div class="row g-4">

                <!-- Brand / About -->
                <div class="col-lg-4 col-md-6">
                    <div class="footer-brand">
                        <div class="d-flex align-items-center gap-2">
                            <img src="data:image/svg+xml;utf8,%3Csvg%20xmlns='http://www.w3.org/2000/svg'%20viewBox='0%200%2024%2024'%20fill='%232563eb'%3E%3Cpath%20d='M12%202L1%207v6c0%205%204%209%2011%209s11-4%2011-9V7L12%202z'/%3E%3C/svg%3E"
                                 width="40" height="40" class="d-inline-block align-text-top" style="margin-top: -16px;" alt="WatchDog Logo">
                            <h3 class="fw-bold mb-3">WatchDog</h3>
                        </div>
                        <p class="text-white-50 mb-0">
                            A lightweight, fast, and secure IoT network scanner built to
                            discover vulnerabilities and provide real-time insights into your devices.
                        </p>
                    </div>
                </div>

                <!-- Features -->
                <div class="col-lg-2 col-md-6 ms-lg-auto">
                    <h6 class="fw-semibold mb-3">Features</h6>
                    <ul class="list-unstyled footer-links">
                        <li>Device Discovery</li>
                        <li>Port Scanning</li>
                        <li>Security Insights</li>
                        <li>Live Dashboard</li>
                    </ul>
                </div>

                <!-- Solutions -->
                <div class="col-lg-2 col-md-6">
                    <h6 class="fw-semibold mb-3">Solutions</h6>
                    <ul class="list-unstyled footer-links">
                        <li>Home Networks</li>
                        <li>IoT Devices</li>
                        <li>Small Offices</li>
                        <li>Security Monitoring</li>
                    </ul>
                </div>

                <!-- Supported -->
                <div class="col-lg-2 col-md-6">
                    <h6 class="fw-semibold mb-3">Supported</h6>
                    <ul class="list-unstyled footer-links">
                        <li>Windows</li>
                        <li>Local Networks</li>
                        <li>IPv4 Scanning</li>
                        <li>Export Reports</li>
                    </ul>
                </div>

                <!-- Developer Highlight -->
                <div class="col-lg-4 col-md-6 mt-4 mt-lg-0">
                    <div class="developer-box p-4 rounded-4">
                        <h6 class="fw-bold text-primary mb-1">Developed By</h6>
                        <h4 class="fw-bold mb-2">Haseeb Anjum</h4>
                        <p class="text-white-50 small mb-3">
                            Creator of WatchDog | Full Stack Developer | Cybersecurity Enthusiast
                        </p>
                        <a href="https://www.linkedin.com/in/HaseebAnjumDev/" target="_blank" class="btn btn-outline-primary btn-sm dev-btn">
                            <i class="bi bi-linkedin me-1"></i> Connect on LinkedIn
                        </a>

                        <div class="btn-group ms-2">
                            <button type="button"
                                    class="btn btn-outline-primary btn-sm dev-btn dropdown-toggle"
                                    data-bs-toggle="dropdown"
                                    aria-expanded="false"
                                    aria-label="Email WatchDog">
                                <i class="bi bi-envelope-fill me-1"></i> E-mail
                            </button>

                            <ul class="dropdown-menu dropdown-menu-end shadow-sm rounded-3 py-2" role="menu" aria-label="More email options"
                                style="border:1px solid rgba(13,110,253,0.06); background: rgba(255,255,255,0.98); min-width: 220px;">
                                <li>
                                    <a role="menuitem" class="dropdown-item d-flex align-items-start gap-2 text-dark py-2 px-3"
                                       target="_blank" rel="noopener noreferrer"
                                       href="https://mail.google.com/mail/?view=cm&fs=1&to=haseebanjum2611@gmail.com"
                                       aria-label="Open contact in Gmail">
                                        <i class="bi bi-envelope-fill text-primary fs-5" aria-hidden="true"></i>
                                        <div class="text-start">
                                            <div class="fw-semibold">Open in Gmail</div>
                                            <small class="text-muted">Compose via Gmail</small>
                                        </div>
                                    </a>
                                </li>
                                <li>
                                    <a role="menuitem" class="dropdown-item d-flex align-items-start gap-2 text-dark py-2 px-3"
                                       target="_blank" rel="noopener noreferrer"
                                       href="https://outlook.live.com/owa/?path=/mail/action/compose&to=haseebanjum2611@gmail.com"
                                       aria-label="Open contact in Outlook web">
                                        <i class="bi bi-box-arrow-up-right text-primary fs-5" aria-hidden="true"></i>
                                        <div class="text-start">
                                            <div class="fw-semibold">Open in Outlook (web)</div>
                                            <small class="text-muted">Compose via Outlook.com</small>
                                        </div>
                                    </a>
                                </li>
                                <li>
                                    <a role="menuitem" class="dropdown-item d-flex align-items-start gap-2 text-dark py-2 px-3"
                                       href="mailto:haseebanjum2611@gmail.com" aria-label="Open contact in default mail app">
                                        <i class="bi bi-mailbox text-primary fs-5" aria-hidden="true"></i>
                                        <div class="text-start">
                                            <div class="fw-semibold">Open in Default Mail App</div>
                                            <small class="text-muted">Use your system mail client</small>
                                        </div>
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            <hr class="border-secondary mt-5 mb-3">

            <div class="d-flex flex-column flex-sm-row justify-content-between text-white-50 small">
                <span>&copy; <span id="footerYear"></span> WatchDog. All rights reserved.</span>
                <span class="mt-2 mt-sm-0">Designed & Developed by <strong class="text-light">Haseeb Anjum</strong></span>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS bundle (includes Popper) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

    <!-- FontAwesome JS -->
    <script type="module" src="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@7.1.0/js/all.min.js"></script>

    <!-- Main JS File -->
    <script src="assets/js/main.js" defer></script>

</body>
</html>
"@

  $outPath = Join-Path $root ("$index.html")
  Set-Content -Path $outPath -Value $out -Encoding UTF8
}

for ($i = 1; $i -le 11; $i++) {
  $pattern = ('(?s)<article class="blog-post" id="post-{0}">.*?</article>' -f $i)
  $m = [regex]::Match($src, $pattern)
  if (-not $m.Success) {
    throw "Could not find post-$i"
  }
  Write-PostPage -index $i -articleHtml $m.Value
}

Write-Host 'Generated 1.html..11.html'
