# BDO Steam2PA Launcher

A lightweight, highly configurable, batch-based PA Launcher switcher for **Steam's Black Desert**.  
This tool integrate both PA Launcher and Steam into one installation and helps improve the experience of starting PA Launcher through Steam while also keep track of playtime and online status.

Inspired by [Stapleton’s BDOLaunchProxy](https://github.com/Stapleton/BDOLaunchProxy).

---

## Features  

- Use Steam to **Track your in-game playtime**, even when using PA account.
- **Dual Launch Modes**, _adjustable via ```.ini``` file_:
  - **Auto Mode:** Launches with the chosen client (Steam or PA) automatically.
  - **Manual Mode:** Allows selecting the client each time the game starts.
- **Easily switch between Steam and PA** via **Manual Mode** by changing the ```.ini``` file.
- **Steam version function as normal** as the necessary arguments and parameters passed to the launcher. The Steam Features and Steam Overlay works as normal.
- **Automatically closes the launcher and the proxy** once the game client exits. So you don't need to manually close them.

## Downsides

- The PA Launcher doesn't support other _Steam Features_ such as **Steam Overlay** (and probably will never do).
- Launching the game still requires using its corresponding launcher.
- Need to keep a cmd window running *(I know, I already tried to make it hidden)*.

---

## How it Works

It works by launching a proxy to star either Steam or PA launcher, so the Steam sees the process and keep track the playtime, as if the game are Steam's. Then easily switch to **Steam account** by configuring ```.ini``` file. 

It eliminate the need to have 2 different installation of the same game. While Centralize the launch of the game through Steam. It also handles the Steam and PA version properly. 

It keep track if the game still running, so when it closes it can automatically close the launcher and itself completely, leaving no need to manually close the launcher and the proxy when you done playing.

---

## Download

Download [latest version](https://github.com/innosensius/bdo-steam2pa/releases/latest) or at the [release page](https://github.com/innosensius/bdo-steam2pa/releases).

---
## How to Install

### Merging Steam and PA game files (Optional)

_While this step is optional, it's highly recommended since having two separate game files that essentially the same can take up a lot of space, since remembering the game client can go up to **80+GB**_.

1. Install Black Desert Online through Steam.
2. Download & Install Pearl Abyss Launcher for Black Desert Installer via Pearl Abyss's Website.
3. Open **Pearl Abyss Launcher**.
4. If you already install BDO from PA Website, delete/uninstall the game from the PA launcher.
5. Press Install and then pause or stop.
6. Close The Launcher.
7. Open File Explorer and navigate to ```%AppData%\Pearl Abyss Launcher```
8. Open ```config.json``` and find ```LocalInstallationPath{}```
9. Open Steam and Browse file for Black Desert Online, Copy the path to the folder (Should end with /Black Desert Online/).
10. Paste the Path into ```LocalInstallationPath{}``` in the ```config.json``` and make sure the path is the same for both Steam and PA version.
11. Restart the PA Launcher. You should see the Button is **Start** instead of **Install** or **Continue**.
12. Close the Launcher.

_**Note:** You can stop here if you just want to merge the game files. But, you won't be able to keep track of your playtime via steam, and you'll have to launch Website PA Account via PA Launcher directly._

### Keep track of your game and launch directly through Steam

1. Navigate to BDO Steam Installation folder (Usually at *```C:\Program Files (x86)\Steam\steamapps\common\Black Desert Online```*).
2. Rename the ```BlackDesertLauncher.exe``` into ```Steam_BlackDesertLauncher.exe```
3. Download the **bdo-steam2pa** [latest release](https://github.com/innosensius/bdo-steam2pa/releases/latest).
4. Place the ```bdo-steam2pa.zip``` into the installation folder.
4. Unzip/Copy all the files into the installation folder.
5. Right click ```BlackDesertLauncher.ini``` and choose "Edit" (If you're on Windows 11 choose "Edit in Notepad").
6. Configure the ```BlackDesertLauncher.ini``` files:
- Set MODE, to switch between **Auto Mode** and **Manual Mode**.

  To automatically launch the game base on ```CLIENT``` from ```.ini```:
  ```
  set MODE=0
  ```

  To choose which ```CLIENT``` to run everytime you launch the game, regardless the ```CLIENT``` value in ```.ini``` file:
  ```
  set MODE=1
  ```

- Set which CLIENT to run, set it to 1 for **Steam**, and 2 for **PA** _(Only works when the ```MODE``` is set to 1)_

  To launch Steam Version:
  ```
  set CLIENT=1
  ```

  To launch PA version:
  ```
  set CLIENT=2
  ```

- Set Path for both **Steam** and **Pearl Abyss Launcher**.

  For **Steam Version**:

  ```
  set STEAM_LOCATION=[STEAM INSTALLATION FOLDER]
  set STEAM_LAUNCH=Steam_BlackDesertLauncher.exe
  ```

  For **PA Version**:

  ```
  set NONSTEAM_LOCATION=[PA LAUNCHER PATH HERE]
  set NONSTEAM_LAUNCH=Pearl Abyss Launcher.exe
  ```

#### To find your **Steam Installation Folder**:
1. Open Steam. 
2. Find **Black Dessert** game.
3. Right Click on the **Black Desert**, choose *Manage*, and then *Browse local files*.<br />
   **-or-**<br />
   Navigate to Black Desert, click the *gear icon* and choose *Manage*, then *Browse Local Files*.
5. Copy the Path to the folder.
 
_**Note:** If you can't found the shortcut, Steam installation folder usually is in:_
```
C:\Program Files (x86)\Steam\steamapps\common\Black Desert Online
```

#### To find your **PA Launcher**:
1. Find your Pearl Abyss Launcher Shortcut on Desktop. 
2. Right Click and Open File Location.
3. Copy the Path to the folder.
 
_**Note:** If you can't found the shortcut, PA Launcher usually is in:_ 
```
%LocalAppData%\Pearl-Abyss-Launcher
```

Here's an example of what it should look like:
```
MODE=0
CLIENT=2
STEAM_LOCATION=C:\Program Files (x86)\Steam\steamapps\common\Black Desert Online
STEAM_LAUNCH=Steam_BlackDesertLauncher.exe
NONSTEAM_LOCATION=C:\Users\user\AppData\Local\Pearl-Abyss-Launcher
NONSTEAM_LAUNCH=Pearl Abyss Launcher.exe
```

7. Save the file.
8. Launch the game from the Steam, and make sure the launcher launch the correct launcher you've set. A cmd window would appear **DO NOT CLOSE IT** it needs to run in the background to be able to use Steam in game tracking. It'll automatically close itself.
9. Change the ```DEFAULT``` in ```BlackDesertLauncher.ini``` to switch your launcher.

_**Note:** It is highly advisable to keep the `bdo-steam2pa.zip` file inside your installation folder, since Steam might replace `BlackDesertLauncher.exe` after an update. If this happens, simply replace Steam's `BlackDesertLauncher.exe` with the one from `bdo-steam2pa.zip`._


---

## How to Uninstall

1. Navigate to BDO Steam Installation folder (Usually at *```C:\Program Files (x86)\Steam\steamapps\common\Black Desert Online```*).
2. Delete *```BlackDesertLauncher.exe```* and *```BlackDesertLauncher.ini```* from installation folder.
3. Rename ```Steam_BlackDesertLauncher.exe``` back to ```BlackDesertLauncher.exe```, or do **File Integrity Check** via Steam.

---

## Notes  

- This is an **unofficial fan-made utility**.
- The ```.exe``` doesn't have an icon. So, feel free to convert the ```source code``` yourself with tools such as **BattoExe** and add your own icon.
- You **still need a valid installation** of Steam's Black Desert Online and Official Pearl Abyss Website.
- Tested on **Windows 10/11**.

#### Other Notes

##### Steam features missing in PA version

The issues is to be able to use Steam Overlays, etc. Steam needs to inject the ```GameOverlayRenderer.dll``` into the game files. fowarding the Steam's arguments and parameters also doesn't work since doing that, the PA Launcher thinks it is a Steam Launcher, and lock itself with Steam's PA ID login. Adding the game as a Non-Steam game also doesn't work in my case.

If anyone have a workaround for it, that'll be very helpful!

##### The need to keep a cmd window rocess running

As far as I know, Steam needs to be able to detect if the parent process is visible(?) and still running. So far I have no workaround for that.

---

## Credits  

- This project was written from scratch by [innosensius](https://github.com/innosensius). 
- Based on the idea of [BDOLaunchProxy](https://github.com/Stapleton/BDOLaunchProxy) by **Stapleton**.
- All game assets, names, and icons belong to **Pearl Abyss**.
