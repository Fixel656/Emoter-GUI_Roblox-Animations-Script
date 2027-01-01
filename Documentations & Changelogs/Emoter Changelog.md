### V6 BETA 6.5 (V5.9965):
- Now EnableBetaTest setting is saving and loading ONLY from General settings file
- Now save files are easier to read
- Fixed an error where choise buttons are higher than notification's text
- Now Settings frame will be always right from Main frame Despite the width of Main frame
- FINALLY fixed  a problem with local files loading incorrectly (or not loading at all) on first launch. But now this is no longer fixes automatically: you will receive a notification that can be used to load files again
- Now AltIdle animations will always have speed 1
- Added new switchable logic for StopAnims hotkey: it won't stop Movement animations if any of animations with other types is playing. So, for example, to stop all playing Movement and Non-Movement animations, you can just double-press a hotkey to stop them
- Now ToolAction animations stops instantly
- Other fixes and corrections

### V6 BETA 6 Hotfix (V5.9961):
- Added Setting to disable Open/Close animations of Main Frame
- Added indicator when you type wrong symbols in Add Speed box
- Fixed some errors and made some little optimisations

### V6 BETA 6 (V5.996):
- Replaced simple GUI size settings with new resizing function. Just drag bottom or right edges of Main frame to resize 
- Fixed Hotkeys not working on some executors
  
<img width="430" height="270" alt="Gif" src="https://github.com/user-attachments/assets/edb86b44-d7c4-4a13-a381-5b21dfdf8518" />


### V6 BETA 5 (V5.995):
- Recoded Saving/Loading settings system
- Fixed some bugs

### V6 BETA 4 (V5.994):
- Changed logic of BundleAnimations data in files
- *shrinked functions for adding data from files in script* (doesn't change anything for users)

## V6 BETA (V5.993):
- **Added new ANIMATION BUNDLES feature! It works just like Animation bundles in Roblox (Running, Walking, Idle, Jumping, Swimming and more), But with more features and more customizable, and you can switch between their animations freely. I will add more information, Tutorials and AIDD functions later**
- Along with new big feature, some things, related to Movement animations, was changed to be close to original "Animate" script:
  - Now DefaultWalkSpeed Value is different for each RigType: R15 is set to 16 and R6 is set to 14.5
  - Fade time of most "Running" or "Idle" animations is set to 0.19 (or 0.2)
  - And more...
- New Type tags for "Running" type: "Until*Number*" Makes animation play until chosen running speed and "OnJump" Makes animation not to stop when jumping (even if "Stop animation while jumping" setting works)(~~Works only for Bundles for now~~)
- Now you will be notified if some files won't load properly
- Now any HoverText or PreviewFrame won't apeear while you're dragging any GUI
- Linked **AnimationFadeEnabled** setting to **HigherPriority** setting as **HigherPriority** breaks animation's fade time in ANY case
- Now tip for Checking Emoter's Github to learn about SGA is changed and is visible only if **EnableLocalSGA** or **EnableGithubSGA** is enabled
- Removed some unnecessary things ​​from the script
- Changed Preview Character loading logic. Now script will load MUCH faster (at least by 0.5 seconds) as the function runs in parallel with the script
- Now Config file is separated by 2 files: one with settings and other for other stats such as Launches count, Last used version, etc. Stats file is one for ALL games
- Fixed an issue for HoverText when test is layering one on another. Now they will be shown in order, but appearing/disappearing animations are now deleted as it will cause visual glitches
- Emoter now remembers if StopDefaultAnims or PauseAnimHandlerScript options were enabled before restarting. Also now if there's no in-game AnimationHandler can be found, buttons of these options will be marked
- Fixed Search function error when you type capital letters
- Disabled ToolAction Animations changing priority to "Action" when not using any Emotes or Movement animations as it can cause some priority issues with some of ToolAction Animations
- Other fixes and more

<img width="569" height="360" alt="image" src="https://github.com/user-attachments/assets/a15db179-c943-4225-82c7-27ac75f4cd29" />

### V5.61 & V5.62:
- Found and fixed a critical bug that makes script stop in start, which happens on *some* executors if you don't have some folders in your Workspace file folder
- Added New BETA notification

### V5.6:
- Changed Animations adding functions inside script (doesn't affect ANY SGA, maded mostly for optimizations and to prevent some possible errors to appear later)
- Added NEW notifications system. Actually, it's taken from Rayfield, but fixed, updated and with new functions
- Now when a critical error occurs, the state in which it happened is showed. Also you can press "Launch again" button to try launching again
- Added versions to SGA files
- Changed looped state for some R15 animations
- Made some changes for PauseAnims functions, still a bit unstable
- Added "Show Specific category on launch" Setting
- Fixed error when a settings file is missing

### V5.57:
- Added BETA Test. You can access it by enabling it's setting in Settings
- Added metadata. With it you will be informed if you are using an outdated version, and (maybe) chance of specific game settings loading from file on first launch will be higher, if not 100%

### V5.55:
- Added local launches counter which may be used later
- Now you will be notificated if you are using newer version
- Made minimized frame smaller. Also it becomes half-transparent after 7 seconds if you're not interacting with it
- Reduced the gaps between the buttons and made the buttons themselves larger
- Fixed some visual glitches happening when restarting gui

### V5.51:
- Changed AddAnimation button: now it has a "+" sign in corner instead of pen
- Made hints for AddAnimation button more clear

### V5.5:
- Fixed Id for animations: FloatChillSit, FortniteDance and TakeTheL. Along with it any animation that can't be loaded will be marked by red
- Added Ability to play non-Running/non-Idle animations as Running or Idle (RightAlt+Click for Running and RightControl+Click for Idle). Priority Change hotkey now works only for LeftAlt
- Now when you use **LeftAlt+Click** on Animation foth Action4 priority, it will have Action3 Priority
- Added "Top Most" setting. When enabled, it will be on top of **ANY** Gui
- Now if you use settings saved for a specific game, it will be indicated on **top-left** corner of settings window. Also if you will be warned if you will try to save settings to main file
- Now Animations Frame, textboxes and checkboxes doesn't share the same color
- Added "Reset Character" hotkey
- Added hints for hotheys on hover
- Added Gui animations and made Gui dragging smoother. You can edit smoothness in settings, on **0** Gui will drag the same as before update
- Deleted some unnecessary lines when disabling UICorners
- Fixed some text in Settings not change it's color when switching to black theme
- Now you can see which animation data loaded from files by hovering on "Animation" icon on **top-left** corner of settings window
- Now DisableAnimate option won't work if there's no such script found in Character
- Now PreviewFrame has UIStroke with color of type of animation you hovered on
- Now you won't see Settings window popping up for a moment every time when Gui appears
- Fixed EmoteWheel hotkey disabling along with others when disabling hotkeys
- Now you can see an error notification appearing if script is broken

### V5.2:
- Now you can save settings separately for each game by clicking RMB on save button
- Deleted some useless console outputs and made others to show only when Show debug info setting is enabled
- Updated animations pausing function: now it immediately pauses ANY animation if it starting to play
- Added setting so ANY animation can be played automatically after restarting GUI/character reappearing (found a reason for adding it)

### V5.1:
- Fixed some critical bugs
- Changed how EmoteWheelEmotes reads information from file

### V5.0.2:
- Fixed GUI not changing old GUI's state to Restarted which was making a lot of errors

### V5.0.1:
- Added a tip for new players if there's no SGA

## V5.0:
- Updated AutoPause function for animation. Now you can put a number right after "Pause" keyword. This number is time when animation should be paused. Also changed time logic
- "HigherPriority" Setting for games that use Action4 animation priority. But sometimes animations looks kinda buggy with it (and i can't fix this), so better use it only when needed
- **"Running" and "Idle" types for animations. "Running" type will change AnimationSpeed depending on the character's speed and stop when character isn't moving (staying). "Idle" type will play whed you're staying. It has a lot of configurations, so check more info on how to use it in my Wiki**
- Made size changing setting
- Added Hints for settings
- Added More R15 animations (Mostly of "Running" and "Idle" types)
- Changed icon when launching
- Fixed a situation where a lot of errors appears in console when deleting/restarting GUI
- Now you can Change priority of animation easily by **Alt+Click**
- Added new category for SGA - "AdditionalData". It handles default walk speed for games (needed for "Running" type) and name of In-game Animation handler (like "Animate" script)
- "Running" and "Idle" types for animations can be played automatically after restarting GUI/character reappearing (made only for these types as i don't think it needs to be for every animation)
- Updated ToolAnimPriority function: now it uses `Humanoid.AnimationPlayed()` instead of `while true do`
- Moved some R15 useless (for me) animations to "AdditionalAnimations" Github file. you can disable it in settings


### V4.3.6:
- Added setting do disable loading SGA (Specific Game Anims) from Github

### V4.3.5:
- Now script uses GameId instead PlaceId
- Now There won't be a message for a category if it's in the file but empty
- Now there won't be duplicates of anims from SpecificGameAnims file if it was loaded from Github file already

### V4.3:
- Fixed Adding Anims from file to ToolAnims lists
- Added more R15 anims
- Changed "algorythm" of UIStroke colors of AnimButtons
- Added VersionText in settings
- Fixed Hotkeys ScrollingFrame being not scrollable if you scroll Settings ScrollFrame
- More fixes

### V4.2:
- Changed Current speed value in Bottom Frame. Now it's Current Anim Info and you can see it by hovering on a "[info]" text. It will show you some info (Speed and Priority) of ALL currently playing animations.
- Set IgnoreGuiInset to true

<img width="277" height="225" alt="image" src="https://github.com/user-attachments/assets/9c82ef5f-567d-4569-af74-eac39444ce68" />

### V4.1:
- Separated ToolAnim Priority setting specifically for Idle and Action anims
- Optimised PlayAnim function
- Binded UIGradient and UICorner settings to save

## V4:
- Added more hotkeys
- Added more settings
- Added Section with Animations for some separate games. It will be places with emotes available in these places specifically.<br/>
I will add it manually and you could add files for yourself in your files folder. I will type available ones in README.<br/>
(You can add a pull request or issue and send me your specific game list so i can add it to Github)<br/>
- Emote wheel (Activate by ",", You can't edit emotes for it in Gui utself (at least for now), You'll need to edit files in EmoterData folder. (Gonna add a guide later).
- Now you can disable UICorners and UIGradients
- Made ScrollBgColor more white for White themes
- Fixed Black theme by making more Ui elements black
- Optimised code by deleting unnecessary strings and making it in right order
- Made settings scrollable and made HotkeysFrame smaller
- Added ReverseAnim option

  <img width="554" height="660" alt="image" src="https://github.com/user-attachments/assets/311e8754-e8d2-45e2-a71f-07fa96d73dbd" />
  <img width="496" height="493" alt="image" src="https://github.com/user-attachments/assets/2172a07a-6be2-460d-a588-422ef495af50" />


### V3.1:
- Fixed Custom Animation Player and changed how it works: now it adds a new animation button to start of Gui (instead of just playing it)
- Fixed check for Preview Frame if character has "Animate" script
- Some other fixes

## V3:
- Added SAVEABLE Settings (Moved PreviewEnabled button along with it)
- Added Ragdoll fall function
- Added Custom Animation player
  
<img width="720" height="357" alt="image" src="https://github.com/user-attachments/assets/ada667c4-50fe-4215-a0e0-6419ac5dc734" />


### V2.9.5:
- Added Search
- Maded some values positions to save on restart

### V2.9:
- Added Divide Frames to visually separate animation buttons (By changing from UIGridLayout to UIListLayout)
- Fixed some UIPadding things

  <img width="473" height="300" alt="image" src="https://github.com/user-attachments/assets/9297a64e-7428-4c3c-a283-d346d3fa942a" />

### V2.8:
- Added Options
- Added UiGradient

  <img width="234" height="134" alt="image" src="https://github.com/user-attachments/assets/dd2b59fd-7b3d-48fa-9746-8ae2271cbf54" />

### V2.6:
- Fixed "Pause" anim function bug when it pauses wrong if you quick enough to play anim with "Pause" Type again
- Added anim Preview Frame (Unexpected, actually). Disabled by default because can be not useful and you can disable it in Gui

### V2.2:
- Fixed Gui Reset when Character reappears (death or something else)
- Fixed colors binding to BgColor

## V2:
- Optimized script and made it easier to edit and add new emotes. Now it uses Functions for making anim buttons and playing anims insted of doing code for each button,
  which saved almost 1000 lines of code before i added more animations (Now it saves even more)
- Made various types and functions for animations
- Now some anims can be paused after 1 second by "Pause" option
- Now you can change LayoutOrder for animations to group them (No visual separations for groups though because of UIGridLayout)
- All anmations now have Action3 or Action4 priority (PriorLow/PriorHigh in script) so you can normally use animations playable by /e
- More R6/R15 animations (88 R15 anims and pair of R6 ones), deleted all previous R15 anims because of their awfulness
- Button to delete Gui
- Showing text for some buttons on hover
- Changed colors in some places and some other changes
- Buttons for currently playing animations are more visible
- You can loop unlooped anims by clicking RMB on them now

  <img width="472" height="299" alt="image" src="https://github.com/user-attachments/assets/6b81659d-1763-4d45-8d4f-7aa5f98ef2dc" />


## V1:
- Added abibily to change animation speed. The number you write in the window is adding to the default speed, 
if you type negative number, it will make animation slower, but if summary speed will be negative, animation won't work, 
and if summary is 0,animation will stuck on first frames. 
- Changed how Gui looks
- Gui will reappear on Player.CharacterAdded so it prevents Gui to disappear or stop working on death
- Button to Destroy Gui
- Added, edited and deleted some R6 animations
- changed Frame dragging from Frame.Draggable to using UiDragDetector (Now the Frame won't stop dragging even if you move mouse very quick)

  <img width="476" height="299" alt="image" src="https://github.com/user-attachments/assets/60f24374-a56a-4e04-83f3-54ce7c427b31" />
