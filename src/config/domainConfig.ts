/**
 * SkyRoute — Domain configuration
 *
 * Central, immutable branding & product-domain constants for the SkyRoute
 * UAV mission planner. Imported once in `src/App.tsx` so the brand wordmark,
 * route planner domain, and feature set stay consistent everywhere.
 */
export const domainConfig = {
  /** Product / brand name rendered in the top navigation bar. */
  appName: 'SkyRoute',

  /** One-line product promise shown in the hero & README. */
  tagline: 'Real-time UAV mission planner & telemetry ingest platform',

  /** Unique reverse-DNS style domain identifier (routing / analytics scope). */
  domain: 'uav-mission',

  /** Semantic accent color token consumed by the M3 design system. */
  accent: 'var(--m3-primary-container)',

  /** Domain feature flags surfaced in the UI & README capability matrix. */
  features: ['Mission builder', 'Google Maps route', 'Telemetry ingest', 'JWT auth'],

  /** M3 radius variants: compact buttons (rounded-md), cards (rounded-lg). */
  radius: {
    button: '0.375rem', // rounded-md
    card: '0.5rem', // rounded-lg
  },
} as const;

export type DomainConfig = typeof domainConfig;
