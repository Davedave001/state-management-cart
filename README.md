# Cart System - State Management Exercise

A simple shopping cart system demonstrating immutable state management in JavaScript.

## Features

- ✅ **Add Item**: Add items to the cart with name, price, and quantity
- ✅ **Remove Item**: Remove individual items from the cart
- ✅ **Calculate Total**: Automatically calculates the total price
- ✅ **Immutable State**: All state updates return new state objects
- ✅ **No Global Variables**: State is encapsulated within the cart manager

## Implementation Details

### Immutable State
- All state updates use the spread operator (`...`) to create new objects
- Original state is never mutated
- Each operation returns a new state object

### No Global Variables
- State is encapsulated within the `createCartManager()` function
- Uses closure to maintain state privately
- Only exposes methods to interact with the state

## Usage

### In Browser
1. Open `index.html` in a web browser
2. Use the form to add items
3. View and manage your cart

### In Node.js
```javascript
const { createCartManager } = require('./cart.js');

const cart = createCartManager();

// Add items
cart.addItem({ name: 'Apple', price: 1.50, quantity: 3 });
cart.addItem({ name: 'Banana', price: 0.75, quantity: 5 });

// Get total
console.log(cart.getTotal()); // 8.25

// Remove item
const state = cart.getState();
cart.removeItem(state.items[0].id);

// Get updated total
console.log(cart.getTotal()); // 3.75
```

## Code Structure

- `cart.js`: Core cart logic with immutable state management
- `index.html`: Interactive demo interface

## Key Functions

- `createCartManager()`: Factory function that creates a cart instance
- `addItem(state, item)`: Pure function to add an item (immutable)
- `removeItem(state, itemId)`: Pure function to remove an item (immutable)
- `calculateTotal(state)`: Pure function to calculate total price

