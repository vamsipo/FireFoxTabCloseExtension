// Listen for messages from the content script
browser.runtime.onMessage.addListener((message) => {
  // Check if the message action is to close the tab
  if (message.action === "closeTab") {
    // Get the current active tab
    browser.tabs.query({ active: true, currentWindow: true })
      .then((tabs) => {
        // Close the current tab
        if (tabs.length > 0) {
          browser.tabs.remove(tabs[0].id);
        }
      })
      .catch((error) => {
        console.error("Error closing tab:", error);
      });
  }
});
