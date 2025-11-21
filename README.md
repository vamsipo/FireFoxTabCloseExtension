# Tab Close on Escape - Firefox Extension

A simple Firefox extension that closes the current active tab when the Escape key is pressed.

## Features

- Closes the current tab when you press the Escape key
- Works on all websites
- Lightweight and simple

## Installation

Since this is a development version, you'll need to install it temporarily in Firefox:

1. Open Firefox
2. Enter `about:debugging` in the URL bar
3. Click on "This Firefox" in the left sidebar
4. Click on "Load Temporary Add-on..."
5. Navigate to this extension's directory and select the `manifest.json` file
6. The extension should now be installed temporarily

## Usage

Once installed, simply press the Escape key on any webpage to close the current tab.

## Development

### Files

- `manifest.json` - Extension configuration
- `background.js` - Background script that handles closing tabs
- `content.js` - Content script that listens for the Escape key press
- `icons/` - Directory containing extension icons

### Adding Icons

Before packaging the extension, you'll need to add icon files:
- Create 48x48 and 96x96 pixel PNG icons
- Place them in the `icons` directory as `icon-48.png` and `icon-96.png`

## Packaging

To create a packaged extension:

1. Create the icon files as mentioned above
2. Zip all the files (manifest.json, background.js, content.js, and the icons directory)
3. Rename the zip file to have a `.xpi` extension

## License

This project is open source and available under the MIT License.
