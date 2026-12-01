// Product ids shown first, in this order, on the Home favorites row and at the top of the Shop.
const FEATURED_IDS = [0, 16, 1]

export function featuredFirst(products) {
  const rank = (product) => {
    const index = FEATURED_IDS.indexOf(product.id)
    return index === -1 ? FEATURED_IDS.length : index
  }
  return [...products].sort((a, b) => rank(a) - rank(b) || a.id - b.id)
}
