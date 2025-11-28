// Quick test to check if migration runs
console.log('Test script starting...');

import('./src/db/migrate.js')
  .then(() => {
    console.log('Migration module loaded');
  })
  .catch(err => {
    console.error('Error loading migration:', err);
  });
