> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).

# How To Build A Desktop Workspace Shell

This HarmonyOS PC sample demonstrates the standard desktop workspace frame built with ArkTS and ArkUI. A resizable folder sidebar, a split list and detail view, tabs in the detail area and a status bar are built from SideBarContainer, Navigation, NavDestination and Tabs; the pane widths, sidebar visibility and active tab are saved to Preferences and restored on the next launch, and hidden tabs are frozen so that they do not re-render.

# Preview

<div>
  <img src="screenshots/1.png" width="24%" />
  <img src="screenshots/2.png" width="24%" />
  <img src="screenshots/3.png" width="24%" />
  <img src="screenshots/4.png" width="24%" />
</div>

# Use Cases

- Show folders in a resizable SideBarContainer with minimum and maximum widths
- Show a list and its detail side by side with Navigation in split mode
- Switch between Details, Activity and Files tabs in the detail page
- Save the sidebar width, list width, sidebar visibility and tab and restore them after a restart
- Freeze hidden tabs so that only the visible tab processes updates
- Show the current folder, item, pane widths and tab in a status bar

# Technology

## Stack

- **Languages**: ArkTS, ArkUI
- **Frameworks**: HarmonyOS Stage Model
- **Tools**: DevEco Studio, Hvigor
- **Libraries**:
    - `@kit.ArkUI`
    - `@kit.AbilityKit`
    - `@kit.ArkData`
    - `@kit.BasicServicesKit`
    - `@kit.CoreFileKit`
    - `@kit.PerformanceAnalysisKit`

## Required Permissions

- None

# Directory Structure

```
entry/
|   src/
|       main/
│   module.json5
│
├───ets
│   ├───common
│   │       Logger.ets
│   │
│   ├───components
│   │       TabPanel.ets
│   │
│   ├───entryability
│   │       EntryAbility.ets
│   │
│   ├───entrybackupability
│   │       EntryBackupAbility.ets
│   │
│   ├───model
│   │       WorkspaceData.ets
│   │
│   ├───pages
│   │       Index.ets
│   │
│   └───services
│           LayoutStore.ets

```

# Constraints and Restrictions

## Supported Device

- HUAWEI MateBook Pro S (HarmonyOS PC, 2in1)
- HarmonyOS PC (2in1) devices

# License

**How To Build A Desktop Workspace Shell** is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.
