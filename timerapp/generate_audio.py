"""
Simple script to generate a notification beep sound.
This creates a short beep that can be used as a notification sound.

To run this script, you need to have the pydub library installed:
pip install pydub

For MP3 export, you also need ffmpeg installed on your system.
"""

try:
    from pydub import AudioSegment
    from pydub.generators import Sine
    
    # Generate a 440Hz (A4 note) beep for 200ms
    beep = Sine(440).to_audio_segment(duration=200)
    
    # Add a short fade in and fade out for smoother sound
    beep = beep.fade_in(50).fade_out(50)
    
    # Increase volume
    beep = beep + 6  # Increase by 6dB
    
    # Export as MP3
    beep.export("assets/audio/notification.mp3", format="mp3")
    print("✅ Audio file created successfully: assets/audio/notification.mp3")
    
except ImportError:
    print("❌ pydub library not found. Creating a placeholder file instead.")
    print("Please install pydub: pip install pydub")
    print("Or manually add a notification.mp3 file to assets/audio/")
    
    # Create an empty placeholder file
    import os
    os.makedirs("assets/audio", exist_ok=True)
    with open("assets/audio/notification.mp3", "w") as f:
        f.write("")
    print("⚠️  Placeholder file created. Please replace with actual audio file.")
