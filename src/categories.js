// Shop tabs, in display order. Within a tab, products show in the order of `ids`; any id not listed falls under Accessories, after the rest.
export const CATEGORIES = [
  { slug: 'houses', label: 'Houses', ids: [0, 1, 11, 20] },
  { slug: 'lounging', label: 'Lounging', ids: [16, 2, 3, 21] },
  { slug: 'travel', label: 'Travel', ids: [5, 6, 14, 15] },
  { slug: 'play', label: 'Play', ids: [9, 18, 19] },
  { slug: 'accessories', label: 'Accessories', ids: [4, 7, 8, 22] },
]

const FALLBACK = 'accessories'

export function categoryOf(product) {
  return CATEGORIES.find(category => category.ids.includes(product.id))?.slug ?? FALLBACK
}

export function findCategory(slug) {
  return CATEGORIES.find(category => category.slug === slug) ?? CATEGORIES[0]
}

export function inCategory(products, slug) {
  const { ids } = findCategory(slug)
  const rank = (product) => (ids.includes(product.id) ? ids.indexOf(product.id) : ids.length)
  return products.filter(product => categoryOf(product) === slug).sort((a, b) => rank(a) - rank(b) || a.id - b.id)
}
