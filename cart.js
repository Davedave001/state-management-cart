// Cart System with Immutable State Management

// Initial state factory
const createInitialState = () => ({
  items: []
});

// Add item to cart (immutable)
const addItem = (state, item) => {
  return {
    ...state,
    items: [...state.items, { ...item, id: Date.now() }]
  };
};

// Remove item from cart (immutable)
const removeItem = (state, itemId) => {
  return {
    ...state,
    items: state.items.filter(item => item.id !== itemId)
  };
};

// Calculate total price
const calculateTotal = (state) => {
  return state.items.reduce((total, item) => {
    return total + (item.price * (item.quantity || 1));
  }, 0);
};

// Cart manager (encapsulates state)
const createCartManager = () => {
  let state = createInitialState();

  return {
    // Get current state (returns a copy to prevent external mutations)
    getState: () => ({ ...state, items: [...state.items] }),
    
    // Add item
    addItem: (item) => {
      state = addItem(state, item);
      return state;
    },
    
    // Remove item
    removeItem: (itemId) => {
      state = removeItem(state, itemId);
      return state;
    },
    
    // Calculate total
    getTotal: () => calculateTotal(state),
    
    // Get items count
    getItemsCount: () => state.items.length,
    
    // Clear cart
    clearCart: () => {
      state = createInitialState();
      return state;
    }
  };
};

// Export for use in other modules
if (typeof module !== 'undefined' && module.exports) {
  module.exports = {
    createCartManager,
    createInitialState,
    addItem,
    removeItem,
    calculateTotal
  };
}

