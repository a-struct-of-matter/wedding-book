import type { SVGProps } from 'react';

type MotifProps = SVGProps<SVGSVGElement>;

export function WeddingRings(props: MotifProps) {
  return (
    <svg viewBox="0 0 72 64" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true" focusable="false" {...props}>
      <circle cx="26" cy="43" r="16" />
      <circle cx="46" cy="43" r="16" />
      <path d="M36 28 20 13C10 4 20-3 28 5l8 8 8-8c8-8 18-1 8 8L36 28Z" />
    </svg>
  );
}
