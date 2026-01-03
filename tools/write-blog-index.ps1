$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$outPath = Join-Path $root 'blog.html'

$html = @'
<!DOCTYPE html>
<html lang="en">
<head>

    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>WatchDog Blog - Network Security & Cybersecurity for IoT Devices</title>
    <meta name="description" content="Professional cybersecurity and network-security articles for safer IoT environments. Practical guidance inspired by the WatchDog workflow: discovery, scanning, monitoring, and reporting." />
    <meta name="keywords" content="WatchDog blog, IoT security, network security, cybersecurity, device discovery, ARP scanning, port scanning, vulnerability management, zero trust, segmentation, incident response, monitoring, logging" />
    <meta name="author" content="Haseeb Anjum" />
    <meta name="robots" content="index, follow" />
    <link rel="canonical" href="https://watchdogsecurities.tech/blog.html" />

    <!-- Open Graph -->
    <meta property="og:type" content="website" />
    <meta property="og:url" content="https://watchdogsecurities.tech/blog.html" />
    <meta property="og:title" content="WatchDog Blog - Network Security & Cybersecurity for IoT" />
    <meta property="og:description" content="Professional network security and cybersecurity guidance for safer IoT networks - aligned with WatchDog's discovery, scanning, monitoring, and reporting workflow." />
    <meta property="og:image" content="https://watchdogsecurities.tech/assets/images/og-image.png" />

    <!-- Twitter Card -->
    <meta name="twitter:card" content="summary_large_image" />
    <meta name="twitter:url" content="https://watchdogsecurities.tech/blog.html" />
    <meta name="twitter:title" content="WatchDog Blog - Network Security & Cybersecurity for IoT" />
    <meta name="twitter:description" content="Long-form cybersecurity and network security posts for IoT environments, inspired by WatchDog's scanning and monitoring workflow." />
    <meta name="twitter:image" content="https://watchdogsecurities.tech/assets/images/og-image.png" />

    <!-- Favicon -->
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

    <!-- Structured data: Blog page -->
    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "Blog",
      "name": "WatchDog Blog",
      "url": "https://watchdogsecurities.tech/blog.html",
      "description": "Professional cybersecurity and network-security articles focused on IoT environments, aligned with WatchDog's discovery, scanning, monitoring, and reporting workflow.",
      "publisher": {
        "@type": "Person",
        "name": "Haseeb Anjum"
      }
    }
    </script>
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

    <!-- Blog Hero -->
    <header class="blog-hero" id="top">
        <div class="container">
            <span class="blog-kicker"><i class="bi bi-journal-text" aria-hidden="true"></i> WatchDog Blog</span>
            <h1 class="display-5 fw-bold mt-3 mb-2">Network Security & Cybersecurity for IoT</h1>
            <p class="lead text-muted mb-4">
                Browse in-depth, practical security articles inspired by the WatchDog workflow: discover devices, scan services,
                interpret risk, monitor continuously, and export clear reports.
            </p>

            <div class="blog-hero-meta">
                <div class="meta-chip"><i class="bi bi-shield-check" aria-hidden="true"></i><span>Security-first guidance</span></div>
                <div class="meta-chip"><i class="bi bi-wifi" aria-hidden="true"></i><span>Network & IoT focus</span></div>
                <div class="meta-chip"><i class="bi bi-file-earmark-pdf" aria-hidden="true"></i><span>Actionable takeaways</span></div>
                <div class="meta-chip"><i class="bi bi-calendar3" aria-hidden="true"></i><span>Updated Jan 3, 2026</span></div>
            </div>
        </div>
    </header>

    <!-- Blog index (cards) -->
    <main class="blog-main">
        <div class="container">
            <section class="blog-section" aria-label="Blog articles">
                <div class="row g-4">
                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">Building a Safer Home IoT Network: A WatchDog-Inspired Blueprint</h2>
                                <p class="card-text mb-0">A practical blueprint for inventory, segmentation, defensive scanning, credential hygiene, and continuous monitoring.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-router" aria-hidden="true"></i>IoT hardening</span>
                                    <span class="tag"><i class="bi bi-diagram-3" aria-hidden="true"></i>Architecture</span>
                                </div>
                                <a class="stretched-link" href="1.html" aria-label="Read: Building a Safer Home IoT Network"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">ARP Discovery & Device Inventory: Why Visibility Beats Guesswork</h2>
                                <p class="card-text mb-0">How ARP-level discovery builds real device visibility - and why inventory is the foundation of security.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-broadcast" aria-hidden="true"></i>Discovery</span>
                                    <span class="tag"><i class="bi bi-list-check" aria-hidden="true"></i>Inventory</span>
                                </div>
                                <a class="stretched-link" href="2.html" aria-label="Read: ARP Discovery & Device Inventory"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">Port Scanning for Defense: Interpreting Open Ports on IoT Devices</h2>
                                <p class="card-text mb-0">Turn scan results into risk decisions: which ports are justified, which should be closed, and which must be isolated.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-shield" aria-hidden="true"></i>Attack surface</span>
                                    <span class="tag"><i class="bi bi-plug" aria-hidden="true"></i>Ports</span>
                                </div>
                                <a class="stretched-link" href="3.html" aria-label="Read: Port Scanning for Defense"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">Zero Trust for Small Networks: Practical Segmentation and Access Control</h2>
                                <p class="card-text mb-0">Simple segmentation patterns that reduce lateral movement without enterprise complexity.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-shield-lock" aria-hidden="true"></i>Zero trust</span>
                                    <span class="tag"><i class="bi bi-diagram-2" aria-hidden="true"></i>Segmentation</span>
                                </div>
                                <a class="stretched-link" href="4.html" aria-label="Read: Zero Trust for Small Networks"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">TLS, Certificates, and Secure Admin Panels: Reducing Credential Theft</h2>
                                <p class="card-text mb-0">What "secure web admin" really means for IoT - and how to reduce credential theft and session hijacking risks.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-lock" aria-hidden="true"></i>TLS</span>
                                    <span class="tag"><i class="bi bi-key" aria-hidden="true"></i>Credentials</span>
                                </div>
                                <a class="stretched-link" href="5.html" aria-label="Read: TLS and Secure Admin Panels"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">Logging and Alerting on the Edge: Turning Signals into Incidents</h2>
                                <p class="card-text mb-0">A practical approach to alerts: what to log, what to monitor, and how to avoid noise while catching real incidents.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-bell" aria-hidden="true"></i>Alerting</span>
                                    <span class="tag"><i class="bi bi-activity" aria-hidden="true"></i>Monitoring</span>
                                </div>
                                <a class="stretched-link" href="6.html" aria-label="Read: Logging and Alerting on the Edge"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">Firmware, Supply Chain, and Vulnerability Management for IoT</h2>
                                <p class="card-text mb-0">How to manage updates, evaluate vendors, and reduce risk from insecure components and supply-chain issues.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-cpu" aria-hidden="true"></i>Firmware</span>
                                    <span class="tag"><i class="bi bi-shield-exclamation" aria-hidden="true"></i>Vulns</span>
                                </div>
                                <a class="stretched-link" href="7.html" aria-label="Read: Firmware and Vulnerability Management"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">Incident Response Playbook for Home/SMB IoT Compromise</h2>
                                <p class="card-text mb-0">A step-by-step playbook tailored for small networks: contain, eradicate, recover, and learn from IoT incidents.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-lightning" aria-hidden="true"></i>IR</span>
                                    <span class="tag"><i class="bi bi-life-preserver" aria-hidden="true"></i>Recovery</span>
                                </div>
                                <a class="stretched-link" href="8.html" aria-label="Read: Incident Response Playbook"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">Secure DNS, Filtering, and Egress Control for IoT Networks</h2>
                                <p class="card-text mb-0">Use DNS and egress control to reduce tracking, block known-bad domains, and spot suspicious connections.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-globe" aria-hidden="true"></i>DNS</span>
                                    <span class="tag"><i class="bi bi-funnel" aria-hidden="true"></i>Filtering</span>
                                </div>
                                <a class="stretched-link" href="9.html" aria-label="Read: Secure DNS and Egress Control"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">Threat Modeling Your IoT Network (STRIDE) - From Theory to Action</h2>
                                <p class="card-text mb-0">A practical walkthrough that turns STRIDE into concrete network and device hardening actions.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-diagram-3" aria-hidden="true"></i>Threat model</span>
                                    <span class="tag"><i class="bi bi-clipboard-check" aria-hidden="true"></i>STRIDE</span>
                                </div>
                                <a class="stretched-link" href="10.html" aria-label="Read: Threat Modeling (STRIDE)"></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6 col-lg-4">
                        <div class="card shadow-sm h-100 blog-index-card">
                            <div class="card-body">
                                <h2 class="h5 card-title mb-2">Wi-Fi Security Hardening: WPA3, Isolation, and Rogue Device Defense</h2>
                                <p class="card-text mb-0">Harden Wi-Fi with WPA3, isolation, safer onboarding, and practical defenses against rogue devices and weak clients.</p>
                                <div class="tag-row">
                                    <span class="tag"><i class="bi bi-wifi" aria-hidden="true"></i>Wi-Fi</span>
                                    <span class="tag"><i class="bi bi-shield-check" aria-hidden="true"></i>Hardening</span>
                                </div>
                                <a class="stretched-link" href="11.html" aria-label="Read: Wi-Fi Security Hardening"></a>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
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
'@

Set-Content -Path $outPath -Value $html -Encoding UTF8
Write-Host "Wrote $outPath"
