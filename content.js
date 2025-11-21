// Listen for the Escape key press
document.addEventListener('keydown', function(event) {
  // Check if the pressed key is Escape (key code 27)
  if (event.key === 'Escape' || event.keyCode === 27) {
    // Send a message to the background script to close the current tab
    browser.runtime.sendMessage({ action: "closeTab" });
    
    // Prevent default action of the Escape key (if any)
    event.preventDefault();
  }
});
