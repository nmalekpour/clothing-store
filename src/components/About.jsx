import { useState } from 'react'
import useInventory from '../useInventory'
import InventoryStatus from './InventoryStatus'

const executives = [
  {
    number: '01',
    name: 'Iris Kuo',
    image: '/images/iris.jpg',
    role: 'Director of Payments and Engineering',
    education: 'MSCSE @ The Ohio State Univeristy',
    experience: 'AICure, Software Engineering Intern | 2026.05–2027.08\nMitac, Software Engineer | 2024.02–2025.01',
    passions: 'Iris enjoys building end-to-end products that connect intuitive interfaces with robust backend systems. Her interests span full-stack development, cloud infrastructure, and AI integration.',
  },
  {
    number: '02',
    name: 'Niki Malekpour',
    image: '/images/niki.jpg',
    role: 'Director of Product and Engineering',
    education: 'BSCSE @ The Ohio State University',
    experience: 'WillowTree, Software Engineering Intern | 2026.05–2026.08',
    passions: 'Niki enjoys full-stack development and building polished products from the interface down to the code behind it, with a strong focus on user experience and attention to detail.',
  },
  {
    number: '03',
    name: 'Anna Krivoy',
    image: '/images/anna.jpg',
    role: 'Director of Data and Engineering',
    education: 'BSCIS @ The Ohio State University',
    experience: 'Marathon Petroleum Corporation, Software Engineer Intern 2026.05-2026.08',
    passions: 'Anna is a software engineer with a passion for people, design, and high-level product thinking. She cares about building intentional products that solve real problems and spark a little joy along the way.',
  },
]

function TeamPortrait({ person }) {
  const [failed, setFailed] = useState(false)

  if (person.image && !failed) {
    return <img className="team-portrait" src={person.image} alt={`${person.name}, ${person.role}`} loading="lazy" onError={() => setFailed(true)} />
  }

  return <div className="portrait-placeholder"><span aria-hidden="true">{person.name?.charAt(0) || person.number}</span><p>{person.name ? `${person.name} · Photo coming soon` : 'Team member photo'}</p></div>
}

export default function About() {
  const inventory = useInventory()
  const storyProduct = inventory.products[0]
  return (
    <div className="about-page">
      <header className="editorial-heading"><p className="eyebrow">GET TO KNOW US</p><h1>Made for rabbits.<br /><em>Chosen with care.</em></h1><p>Burrow designs houses, carriers and accessories for pet rabbits, with a focus on quality, safety and good design.</p></header>
      <section className="story-grid" aria-labelledby="story-heading">
        <div className="story-image"><InventoryStatus {...inventory} />{storyProduct && <img src={storyProduct.image} alt={storyProduct.name} loading="lazy" />}</div>
        <div className="story-copy"><p className="eyebrow">OUR STORY</p><h2 id="story-heading">A shop made<br />just for rabbits.</h2><p>Most pet stores are built around dogs and cats, and rabbits get one small shelf in the back. Burrow is a whole shop for them: sturdy houses, accessories that actually fit, and thoughtful details that make everyday life better for them.</p><p>We keep the collection small, choose rabbit-safe materials, and make shopping for your rabbit as simple as it should be.</p></div>
      </section>
      <section className="values-grid" aria-label="Mission, vision, and strategy">
        <article><p className="eyebrow">01 / OUR MISSION</p><h2>Healthier, happier rabbits.</h2><p>To make rabbits more comfortable at home with safe, well-made products and a simple, helpful shopping experience.</p></article>
        <article><p className="eyebrow">02 / OUR VISION</p><h2>The rabbit owner’s first stop.</h2><p>To become the trusted shop for rabbit owners, from first-time owners to lifelong rabbit lovers.</p></article>
        <article><p className="eyebrow">03 / OUR STRATEGY</p><h2>Focused, safe and well made.</h2><p>We keep a focused collection, check every item for rabbit safety, and let customer feedback guide what we offer next.</p></article>
      </section>
      <section className="team-section" aria-labelledby="team-heading">
        <div className="section-heading"><div><p className="eyebrow">THE PEOPLE BEHIND THE VISION</p><h2 id="team-heading">Meet Our Executives</h2></div></div>
        <div className="team-grid">{executives.map((person) => <article className="team-card" key={person.number}>
          <TeamPortrait person={person} />
          <p className="eyebrow">{person.role}</p>
          <h3>{person.name || `[Team Member ${person.number} Name]`}</h3>
          <dl className="team-details">
            <dt>Education</dt><dd>{person.education}</dd>
            <dt>Experience</dt><dd>{person.experience}</dd>
            <dt>Passions</dt><dd>{person.passions}</dd>
          </dl>
        </article>)}</div>
      </section>
    </div>
  )
}
