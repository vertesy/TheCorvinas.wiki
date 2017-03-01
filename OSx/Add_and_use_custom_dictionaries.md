# Add and use custom dictionaries conveniently 
For those who type in 2 or more languages.

### Get the spell check dictionary for your language

1. Download e.g. [Hungarian](http://extensions.openoffice.org/en/project/hungarian-dictionary-pack) dictionary from the OpenOffice foundation in `.oxt` format.
2. Extract the mac-compatible `.dic` format
	 - Rename the “some.oxt” file to “some.zip”
	 - Unzip the file
	 - Look for e, select the `.dic` and `.aff` files and 
3. Copy them into `/Users/abelvertesy/Library/Spelling`
	- In finder press cmd+shift+G, paste `~/Library/Spelling/` and press Return.
	- This is contains the dictionaries your Mac uses for spell checking.
	
### Switch languages with a simple hotkey by creating an Apple Script in Automator, and adding a hotkey to it.

1. Open Automator.
- Make a new Service. 3. Make sure it receives 'no input' at all programs.
- Select Run Apple Script (left hand) and paste the following code.

		tell application "Mail"
			tell application "System Events"
				tell application process "Mail"
					set frontmost to true
					try
						click menu item "Show Spelling and Grammar" of menu "Spelling and Grammar" of menu item "Spelling and Grammar" of menu "Edit" of menu bar 1
						beep 0
						-- Put beeps to find out where it went wrong. Set to 0 to keep it silent.
						set fen to window "Spelling and Grammar"
						click pop up button 1 of fen
						set lemenu to menu 1 of pop up button 1 of fen
						
						if selected of menu item "British English" of lemenu is true then
							-- It does not find "Magyar (Library)" but works for other languages. Still it brings you the pop up, so you only have to type M and hit return.
							click menu item "Magyar(Library)" of lemenu
						else
							click menu item "British English" of lemenu
							beep 2
						end if
						click button 1 of fen
					on error
						beep 1
					end try
				end tell
			end tell
		end tell

- Save the file as `~/Library/Services/Change.Language.SpellChecker.scpt`
- Now go to System Preferences > Keyboard > Shortcuts. Select Services from the sidebar and find your service. Add a shortcut by double clicking (none).
- Finally go to System Preferences > Security > Privacy > Accessibility and add Automator and the preferred app to run the shortcut.


#### Incomplete list of Sources

     http://apple.stackexchange.com/questions/175215/how-do-i-assign-a-keyboard-shortcut-to-an-applescript-i-wrote  
     https://discussions.apple.com/thread/1904967?tstart=0
     http://support.postbox-inc.com/hc/en-us/articles/202200820-Dictionaries-in-Other-Languages-on-Mac-OS-X  
