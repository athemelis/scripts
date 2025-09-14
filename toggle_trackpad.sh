#!/bin/bash

# Toggle file to track state
# Synced to Github/Scrips on 2025-09-14
STATE_FILE="/tmp/touchpad_disabled"

if [ -f "$STATE_FILE" ]; then
    # Re-enable touchpad
    defaults delete com.apple.AppleMultitouchTrackpad Clicking 2>/dev/null
    defaults delete com.apple.AppleMultitouchTrackpad TrackpadScroll 2>/dev/null
    defaults delete com.apple.AppleMultitouchTrackpad TrackpadTwoFingerFromRightEdgeSwipeGesture 2>/dev/null
    
    # Alternative method for macOS 15
    killall "Touch Bar agent" 2>/dev/null
    killall ControlStrip 2>/dev/null
    
    rm "$STATE_FILE"
    echo "Touchpad Enabled"
    
    # Force notification
    /usr/bin/osascript << EOF
    display dialog "Touchpad Enabled ✅" buttons {"OK"} default button 1 with title "Touchpad Status" giving up after 1
EOF
else
    # Disable touchpad
    defaults write com.apple.AppleMultitouchTrackpad Clicking -int 0
    defaults write com.apple.AppleMultitouchTrackpad TrackpadScroll -int 0
    defaults write com.apple.AppleMultitouchTrackpad TrackpadTwoFingerFromRightEdgeSwipeGesture -int 0
    
    touch "$STATE_FILE"
    echo "Touchpad Disabled"
    
    # Force notification
    /usr/bin/osascript << EOF
    display dialog "Touchpad Disabled 🚫" buttons {"OK"} default button 1 with title "Touchpad Status" giving up after 1
EOF
fi

# Restart touchpad services
killall Dock
killall SystemUIServer
