const cspHeader = `
    default-src 'self';
    script-src 'self' 'unsafe-eval' 'unsafe-inline' https://umami.l3montree.com;
    style-src 'self' 'unsafe-inline';
    img-src 'self' blob: data:;
    font-src 'self';
    connect-src 'self' https://umami.l3montree.com;
    object-src 'none';
    base-uri 'self';
    form-action 'self';
    frame-src 'none';
    frame-ancestors 'none';
    block-all-mixed-content;
`

/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  images: {
    minimumCacheTTL: 60 * 60 * 24 * 30,
  },
  // Cybersecurity in Defence 2.0 used to live at /cyber-defence-2 and is now the
  // landing page. Temporary (307) on purpose: once the event is archived, the
  // page can come back at this URL.
  async redirects() {
    return [{ source: '/cyber-defence-2', destination: '/', permanent: false }]
  },
  async headers() {
    return [
      {
        source: '/(.*)',
        headers: [
          {
            key: 'Content-Security-Policy',
            value: cspHeader.replace(/\n/g, ''),
          },
        ],
      },
    ]
  },
}

module.exports = nextConfig
