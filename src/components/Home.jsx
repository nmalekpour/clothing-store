import { Link } from 'react-router-dom'
import useInventory from '../useInventory'
import InventoryStatus from './InventoryStatus'
import ProductMedia from './ProductMedia'
import { featuredFirst } from '../featured'

export default function Home() {
  const reduceMotion = typeof window !== 'undefined' && window.matchMedia?.('(prefers-reduced-motion: reduce)').matches
  const inventory = useInventory()
  const { products } = inventory
  return (
    <div className="home-page">
      <section className="hero">
        <div className="hero-copy">
          <p className="eyebrow">THE BUNNY BOUTIQUE</p>
          <h1>Cute things for<br /><em>your favorite bunny.</em></h1>
          <p>Cozy houses, sweet accessories and plenty of funny little things, all made for pet rabbits.</p>
          <Link className="btn btn-primary" to="/purchase">Shop the burrow <span aria-hidden="true">↗</span></Link>
          <span className="hero-caption">Picked with love. Approved by bunnies.</span>
        </div>
        <div className="hero-image">
          {reduceMotion
            ? <img src="/images/bunny-tunnel-poster.jpg" alt="A bunny relaxing in the Pom-Pom Play Tunnel" />
            : <video src="/images/bunny-tunnel.mp4" poster="/images/bunny-tunnel-poster.jpg" autoPlay muted loop playsInline
                aria-label="A bunny relaxing in the Pom-Pom Play Tunnel" />}
          <span>Pom-Pom Play Tunnel</span>
        </div>
      </section>

      <section className="featured-section" aria-labelledby="featured-heading">
        <div className="section-heading"><div><p className="eyebrow">BUNNY-APPROVED PICKS</p><h2 id="featured-heading">Little Favorites</h2></div><Link className="text-link" to="/purchase">See everything <span aria-hidden="true">→</span></Link></div>
        <InventoryStatus {...inventory} />
        {!inventory.loading && !inventory.error && !products.length && <p>No products are available right now.</p>}
        <div className="featured-grid">
          {featuredFirst(products).slice(0, 3).map((product) => <Link className="featured-product" to="/purchase" key={product.id}>
            <div className="product-image"><ProductMedia product={product} loading="lazy" /></div>
            <div><h3>{product.name}</h3><span>{product.price.toLocaleString('en-US', { style: 'currency', currency: 'USD' })}</span></div>
          </Link>)}
        </div>
      </section>

      <section className="philosophy">
        <div className="philosophy-copy">
          <p className="eyebrow">OUR PHILOSOPHY</p>
          <h2>Everything here<br />is made for bunnies.</h2>
          <p>No dog toys in disguise. Every house, carrier and accessory is sized for rabbits, made from bunny-safe materials, and cute (or funny) enough to make you smile.</p>
          <Link className="text-link" to="/about">Discover our story <span aria-hidden="true">→</span></Link>
        </div>
        <img className="philosophy-media" src="/images/garden-hutch.jpg" alt="A wooden garden hutch with flowers on the roof and bunnies on the lawn" loading="lazy" />
      </section>
      <div className="care-banner"><div><p className="eyebrow">HERE WHEN YOU NEED US</p><h2>Questions about your bunny’s new favorite thing?</h2></div><Link className="btn" to="/contact">Contact our team</Link></div>
    </div>
  )
}
