![Lineage OS 23 Banner](./assets/lineageos-23.avif)

# Motorola Moto G Fast (2020) — Android 16 DSU Installation Guide

Run Android 16 on your **Motorola Moto G Fast (2020)** without replacing your stock ROM! This guide covers installing a LineageOS Generic System Image (GSI) through DSU (Dynamic System Updates), while retaining your existing stock installation and Magisk / APatch setup.

## Device compatibility

| Requirement | Details |
|---|---|
| Device | Motorola Moto G Fast (2020) |
| Architecture | ARM64 (NOT A64) |
| Base ROM | Stock Motorola firmware |
| Root | Magisk / APatch required |
| Installation method | DSU / Dynamic System Updates |
| Android version | Android 16 |

> **Important compatibility notice**
>
> This guide is written and tested for the ARM64 variant of the Moto G Fast (2020). I do not own the A64 variant, so I cannot confirm whether these instructions or the recommended GSI will work on it.

## 1. Download the required files

You'll need a compatible LineageOS GSI and DSU Sideloader.

**LineageOS GSI**

[Download from MisterZtr's LineageOS GSI releases](https://github.com/MisterZtr/LineageOS_gsi/releases)

Download a release named similarly to:

`LineageOS-xx.x-xxxxxxxx-VANILLA-EXT4-GSI.7z`

Extract the archive on your computer using [7-Zip](https://www.7-zip.org/). Transfer the extracted `.img` file to your phone.

**DSU Sideloader**

[Download DSU Sideloader releases](https://github.com/VegaBobo/DSU-Sideloader/releases)

Download these two files:

- `app-release.apk` — DSU Sideloader application.
- `module_DSU_Sideloader-gsid.zip` — Magisk module required for this setup.

## 2. Prepare your phone

Before installing the GSI, make sure your phone has sufficient free internal storage.

**Storage requirements**

DSU installation needs additional storage for the dynamic system image. If your storage is nearly full, installation may fail.

I recommend having approximately 20% or more free storage before proceeding.

---

**Option 1: Magisk (Doesn't run right in GSI)**

**Install the required components**

1. Open Magisk.
2. Install `module_DSU_Sideloader-gsid.zip` through the Modules section.
3. Install `app-release.apk`.
4. Reboot your phone to activate the module.

---

**Option 2: APatch (Runs in the GSI)**

**1. Install and set up APatch.**

**2. Install Hybrid Mount.**

- Download and install the Hybrid Mount ZIP through APatch's Modules section.
- Select **Magic Mount** during installation. (Volume down)
- Reboot your phone.

**3. Install DSU Sideloader.**

- Install `module_DSU_Sideloader-gsid.zip` through APatch.
- Reboot your phone.

**4. Install&#x20;**`app-release.apk`**.**

**5. Open DSU Sideloader and grant root access through APatch.**

---

Do **NOT** skip the `module_DSU_Sideloader-gsid.zip` file. It doesn't work without it. I spent 30 minutes troubleshooting it, so spare yourself the time and install it.

Your phone should now be ready for DSU installation.

## 3. Install the Android 16 GSI

**Option 1: DSU Sideloader**

1. Open DSU Sideloader.
2. Create or select a folder for your GSI image.
3. Browse to the extracted `.img` file.
4. Select the image and configure your desired userdata size.
5. Begin installation.
6. Wait for the installation process to complete.

**Option 2: Use the included Windows batch script**

If DSU Sideloader imposes allocation limits or doesn't let you select your desired userdata size, you can use the included `dsutool.bat` script instead.

1. Make sure ADB is installed and working on your computer.
2. Extract the downloaded GSI archive (for example, `.7z`) to obtain the `.img` file.
3. Compress the extracted `.img` into a `.img.gz` file:
   - Open 7-Zip.
   - Right-click the `.img` file.
   - Select **7-Zip → Add to archive...**
   - Set **Archive format** to `gzip`.
   - Set **Compression level** to `1 - Fastest` (lowest compression level) to reduce compression time.
   - Set the archive name to `system.img.gz`.
   - Click **OK**.
4. Transfer the compressed `system.img.gz` file to your phone, preferably into the `Download` folder.
5. Enable USB debugging and connect your phone to your computer.
6. Start ADB and allow the prompt on your phone.
7. Open Command Prompt in the folder containing `dsutool.bat`.
8. Run the script with your image's Android-side path and desired userdata size in GB.
9. The script calculates the uncompressed image size, checks available storage, and calculates the requested userdata allocation.
10. Confirm the installation prompt on your phone and wait for DSU to finish installing.
11. Reboot to the GSI using the notification.
    
Example:

```bat
dsutool.bat /storage/emulated/0/Download/system.img.gz 4
```

**Important notes:**
- The script uses Android's built-in `gzip` and `wc` utilities to calculate the image size.
- The script's storage check is a conservative estimate, not a guarantee that DSU will install successfully.
- Existing DSU images and userdata already consume `/data` storage. Account for them when checking available space.
- Do not delete an existing DSU unless you're sure you no longer need it.
- This method does not bypass Android's actual storage requirements or guarantee larger allocations.


**Recommended application settings**

- **Keep screen on:** Enable this to prevent interruptions while the image is being installed.
- **Unmount SD:** Enable this if needed to avoid storage-related issues.

Installation may take several minutes. Avoid interrupting the process.

## 4. Boot into Android 16

After the installation completes, follow the application's instructions to reboot into the newly installed dynamic system.

Your original stock ROM is retained separately, so you can return to your regular Android installation using the DSU controls.

**Enjoy Android 16 on your Moto G Fast!**

I would recommend **DISABLING** vibration because some UI elements, like the brightness slider, set the vibration motor off like crazy. My suspicion is Android 16 was made for devices with a much better vibration motor, so the "fine haptics" kind of make it vibrate too much.


## 5. Tested features

The following features have been confirmed working on my ARM64 Motorola Moto G Fast (2020):

| Feature | Status |
|---|---|
| Wi-Fi | Working |
| Bluetooth | Working |
| Camera | Working |
| Fingerprint | Working |
| PIN authentication | Working |
| Vibration | Working |

Most functionality appears to work, but this is still an unofficial GSI installation. Expect possible bugs, unexpected behavior, or hardware compatibility issues.

## 6. Battery Life

The Android 16 GSI demonstrated excellent standby battery life on the Moto G Fast (2020).

### Recorded Results

- **Time on battery:** Approximately 11 days and 3 hours.
- **Battery remaining:** 58%.
- **Battery consumed:** Approximately 42%.
- **Average battery consumption:** Approximately 3.8% per day.
- **Battery health:** 93% of original design capacity.
- **Reported maximum capacity:** 3,829 mAh.
- **Wi-Fi:** Disabled.
- **Bluetooth:** Disabled.

### Background Activity

BatteryStats showed very little background activity during the recorded period:

- Approximately 1 minute and 8 seconds of partial wakelocks.
- Approximately 12 seconds of full wakelocks.
- Approximately 3 minutes of SystemUI CPU activity.

### Test Conditions

This was a standby-focused test with both Wi-Fi and Bluetooth turned off. Results will vary with connectivity, screen usage, applications, signal strength, and device condition.

**Notes:** 
- These results represent one device and one test, not a guaranteed battery-life estimate. 
- The recorded test was using `23.2-20260524-VANILLA-EXT4-GSI`.

## 7. Automate "Dual-Boot" flows

Two Automate flows are included to make switching between the host OS and DSU container easier.

**Root access is required for both flows. (if you used this guide you probably already have root)**

### Included Flows

| Flow | Compatibility | Description |
|---|---|---|
| `Dualbootrebootv3.flo` | DSU container only | To reboot while staying in DSU. Designed for the DSU container only. Asks for confirmation before rebooting, without returning to the host OS or using Sticky Mode. |
| `Dualbootv5.flo` | Host OS and DSU container | Detects the current environment, asks for confirmation, and safely shuts down and switches accordingly. |

### Home Screen Shortcuts

For easier access, you can add either flow directly to your Android home screen.

1. Open the desired flow in Automate.
2. Open its **Flow beginning** block.
3. Select **Install home screen shortcut**.
4. Confirm the shortcut if Android asks.

You can then launch the flow directly from your home screen without manually opening Automate and finding it.

## 8. Android 17

Android 17 is also on my radar!

I plan to update this guide with Android 17 installation instructions once a compatible GSI is available and tested on the device.

UPDATE: I tried [eyzner's](https://github.com/eyzner/LineageOS-GSI/releases) Android 17 GSI, No boot. It waits a little bit then goes to recovery. Not trying to troubleshoot. Likely compatibility problem.

## A64 variant (untested)

Have the older A64 variant? You may need a different GSI.

Here are two alternative sources worth trying:

- [Andy Yan's GSI Builds](https://sourceforge.net/projects/andyyan-gsi/files/)
- [LineageOS A64 GSI Releases](https://github.com/Lost-Entrepreneur439/LineageOS-a64_gsi/releases)

**A64 compatibility has not been tested.** I do not own this variant, so I cannot guarantee that either GSI will boot or function correctly.

## Disclaimer & Liability

By following this guide, you acknowledge that modifying your device's software comes with risks. You are doing this entirely at your own risk.

I am **NOT responsible** for:

- Thermonuclear war.
- Broken, corrupted, or otherwise unusable SD cards.
- Bricked devices.
- Bootloops or devices that refuse to boot.
- Lost, corrupted, or damaged data.
- Lost photos, files, apps, or personal information.
- Failed installations or incompatible GSI images.
- Broken hardware features or unexpected software bugs.
- Magisk modules causing problems with your device.
- Your alarm not going off because your phone decided it didn't want to boot.
- Voided warranties or warranty-related issues.
- Any other damage, inconvenience, or unexpected consequences resulting from following this guide.

**YOU HAVE BEEN WARNED.**

This guide is provided *AS IS*, without any guarantees that it will work on your particular device. Compatibility may vary depending on hardware revisions, firmware versions, and installed modifications.

Always back up important data before experimenting. Make sure you understand what you're doing before proceeding.

If your device explodes, gains sentience, starts mining Bitcoin, or declares independence, that's between you and your device.

**Proceed at your own risk.**
