type Props = { readonly ring: string; readonly heart: string; readonly size: number };

export const Mark = ({ ring, heart, size }: Props) => (
  <svg viewBox="90 90 844 844" width={size} height={size} aria-hidden="true">
    <rect
      x="252"
      y="252"
      width="520"
      height="520"
      rx="120"
      transform="rotate(45 512 512)"
      fill="none"
      stroke={ring}
      stroke-width="112"
    />
    <rect x="412" y="412" width="200" height="200" rx="48" fill={heart} />
  </svg>
);
