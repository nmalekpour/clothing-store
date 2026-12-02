// Products whose photo has a matching video clip. The database keeps the still image,
// so cart, review and confirmation thumbnails stay plain pictures.
const videos = {
  '/images/bunny-tunnel-poster.jpg': '/images/bunny-tunnel.mp4',
}

const reduceMotion = typeof window !== 'undefined'
  && window.matchMedia?.('(prefers-reduced-motion: reduce)').matches

export default function ProductMedia({ product, loading }) {
  const video = videos[product.image]
  if (video && !reduceMotion) {
    return <video src={video} poster={product.image} autoPlay muted loop playsInline preload="metadata" aria-label={product.name} />
  }
  return <img src={product.image} alt={product.name} loading={loading} />
}
