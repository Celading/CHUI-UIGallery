package canghui_gallery_components

import cui.*

public class GalleryComponentPackage <: ComponentPackage {
    public func descriptor(): ComponentPackageDescriptor {
        galleryPackageDescriptor()
    }
}

public func galleryPackageDescriptor(): ComponentPackageDescriptor {
    ComponentPackageDescriptor(
        "canghui.gallery.common",
        "CangHui Gallery Common Components",
        "0.3.0"
    )
}

/** State owned by the consumer and retained while viewport or theme settings change. */
public class GallerySurfaceState {
    public let selectedSection = State<Int64>(0)
    public let notificationsEnabled = State<Bool>(true)
    public let checkboxEnabled = State<Bool>(true)
    public let selectedChoice = State<Int64>(1)
    public let sliderValue = State<Float32>(0.62)
    public let stepperValue = State<Int64>(3)
    public let pickerValue = State<Int64>(1)
    public let fieldText = State<String>("CangHui")
    public let notesText = State<String>("Remote dependency resolved.\nCatalogue state remains application-owned.")
    public let comboText = State<String>("CangHui")
    public let dropdownValue = State<Int64>(1)
    public let overviewProgress = State<Float32>(0.68)
    public let architectureChip = State<Bool>(true)
    public let toolingChip = State<Bool>(false)
    public let rating = State<Int64>(4)
    public let page = State<Int64>(2)
    public let step = State<Int64>(1)
    public let breadcrumbIndex = State<Int64>(2)
    public let segment = State<Int64>(1)
    public let tab = State<Int64>(0)
    public let listSelection = State<Int64>(1)
    public let tableSelection = State<Int64>(0)
    public let treeSelection = State<String>("src")
    public let reorderItems = State<Array<String>>(["Design", "Build", "Verify", "Publish"])
    public let richLinkActivated = State<Bool>(false)
    public let revealOpen = State<Bool>(true)
    public let splitRatio = State<Float32>(0.38)
    public let modalOpen = State<Bool>(false)
    public let selectedDate = State<CalendarDate>(CalendarDate(2026, 7, 30))
    public let selectedTime = State<TimeOfDay>(TimeOfDay(10, 30))
    public let toaster = Toaster()
}

/** One named component catalogue rendered unchanged for compact, medium and expanded hosts. */
public func galleryCommonSurface(context: ComponentContext, state: GallerySurfaceState): Unit {
    ZStack {
        match (context.viewport.widthClass()) {
            case ViewportClass.Compact => compactSurface(context, state)
            case ViewportClass.Medium => mediumSurface(context, state)
            case ViewportClass.Expanded => expandedSurface(context, state)
        }
        ToastLayer(state.toaster)
        Modal(state.modalOpen) {
            Panel {
                VStack {
                    Label("Modal", fontSize: 20.fp)
                    Label("Focus stays inside this public CangHui overlay until it is dismissed.", muted: true)
                        .wrap()
                    Button("Close", {=> state.modalOpen.value = false}, role: ButtonRole.Primary)
                        .key("gallery-modal-close")
                }.spacing(12.vp).width(360.vp)
            }
        }
    }
}

private func compactSurface(context: ComponentContext, state: GallerySurfaceState): Unit {
    VStack {
        surfaceHeader(context, state)
        Dropdown(gallerySectionTitles(), state.selectedSection, key: "gallery-compact-sections")
        Divider()
        galleryScroll(context, state, "gallery-compact-scroll")
    }.spacing(12.vp).padding(16.vp)
}

private func mediumSurface(context: ComponentContext, state: GallerySurfaceState): Unit {
    VStack {
        surfaceHeader(context, state)
        sectionSelector(state)
        Divider()
        galleryScroll(context, state, "gallery-medium-scroll")
    }.spacing(14.vp).padding(20.vp)
}

private func expandedSurface(context: ComponentContext, state: GallerySurfaceState): Unit {
    HStack {
        VStack {
            Label("CangHui", fontSize: 20.fp)
            Label("Built-in catalogue", muted: true)
            Divider()
            let sections = gallerySections()
            for (i in 0..sections.size) {
                sectionButton(sections[i].title, i, state)
            }
            Spacer()
            Label("${galleryComponentCount()} named specimens", muted: true)
        }.spacing(8.vp).hug().padding(18.vp).width(220.vp)
        Divider()
        VStack {
            surfaceHeader(context, state)
            Divider()
            galleryScroll(context, state, "gallery-expanded-scroll")
        }.spacing(14.vp).padding(22.vp)
    }.spacing(0.vp)
}

private func sectionSelector(state: GallerySurfaceState): Unit {
    FlowRow {
        let sections = gallerySections()
        for (i in 0..sections.size) {
            sectionButton(sections[i].title, i, state)
        }
    }.spacing(8.vp)
}

private func sectionButton(title: String, index: Int64, state: GallerySurfaceState): Unit {
    Button(title, {=> state.selectedSection.value = index},
        role: if (state.selectedSection.value == index) { ButtonRole.Primary } else { ButtonRole.Normal })
        .key("gallery-section-${index}")
}

private func surfaceHeader(context: ComponentContext, state: GallerySurfaceState): Unit {
    let section = activeSection(state)
    match (context.viewport.widthClass()) {
        case ViewportClass.Compact => VStack {
            Label(section.title, fontSize: 22.fp)
            Label(section.summary, muted: true).wrap()
            Label("${context.viewport.label} / ${hostPlatformName(context.host.platform)}", muted: true)
        }.spacing(2.vp).hug()
        case _ => HStack {
            VStack {
                Label(section.title, fontSize: 22.fp)
                Label(section.summary, muted: true).wrap()
                Label("${context.viewport.label} / ${hostPlatformName(context.host.platform)}", muted: true)
            }.spacing(2.vp).hug()
            Spacer()
            Label("${section.components.size} components", muted: true)
        }.hug()
    }
}

private func activeSection(state: GallerySurfaceState): GallerySectionDescriptor {
    let sections = gallerySections()
    sections[max(0, min(sections.size - 1, state.selectedSection.value))]
}

private func galleryScroll(context: ComponentContext, state: GallerySurfaceState, key: String): Unit {
    ScrollView(key: key) {
        match (state.selectedSection.value) {
            case 1 => inputComponents(context.viewport.widthClass(), state)
            case 2 => navigationComponents(state)
            case 3 => dataComponents(state)
            case 4 => layoutComponents(state)
            case 5 => feedbackComponents(state)
            case 6 => dateMediaComponents(state)
            case 7 => symbolComponents()
            case _ => actionComponents(context.viewport.widthClass(), state)
        }
    }
}

private func actionComponents(viewportClass: ViewportClass, state: GallerySurfaceState): Unit {
    VStack {
        categoryHeader("Actions", "Unified press, hover, cancellation and automatic motion")
        specimen("Button", "cui.Button") {
            buttonSpecimen(viewportClass)
        }
        specimen("IconButton", "cui.IconButton") {
            FlowRow {
                IconButton(IconName.Save) {=> ()}
                IconButton(IconName.Refresh, label: Some("Refresh")) {=> ()}
                IconButton(IconName.Trash, label: Some("Delete"), role: ButtonRole.Danger) {=> ()}
            }.spacing(10.vp)
        }
        specimen("Chip", "cui.Chip") {
            FlowRow {
                Chip("Architecture", state.architectureChip, key: "gallery-chip-architecture")
                Chip("Tooling", state.toolingChip, key: "gallery-chip-tooling")
            }.spacing(10.vp)
        }
        specimen("Badge", "cui.Badge") {
            FlowRow {
                Badge("stable", kind: BadgeKind.Success)
                Badge("interactive", kind: BadgeKind.Accent)
                Badge("attention", kind: BadgeKind.Warning)
                Badge("blocked", kind: BadgeKind.Danger)
            }.spacing(8.vp)
        }
        specimen("Tooltip", "cui.Tooltip") {
            Tooltip(text: "Tooltips wrap any child without changing its layout") {
                Button("Hover for detail", {=> ()})
            }
        }
    }.spacing(14.vp).padding(2.vp)
}

private func buttonSpecimen(viewportClass: ViewportClass): Unit {
    match (viewportClass) {
        case ViewportClass.Compact => VStack {
            HStack {
                Button("Normal", {=> ()})
                Button("Primary", {=> ()}, role: ButtonRole.Primary)
                Button("Danger", {=> ()}, role: ButtonRole.Danger)
            }.spacing(10.vp).hug()
            HStack {
                Button("Custom 320ms", {=> ()}, role: ButtonRole.Primary)
                    .animation(UInt64(320), easing: Easing.EaseOutBack)
            }.hug()
        }.spacing(16.vp).hug()
        case _ => FlowRow {
            Button("Normal", {=> ()})
            Button("Primary", {=> ()}, role: ButtonRole.Primary)
            Button("Danger", {=> ()}, role: ButtonRole.Danger)
            Button("Custom 320ms", {=> ()}, role: ButtonRole.Primary)
                .animation(UInt64(320), easing: Easing.EaseOutBack)
        }.spacing(10.vp)
    }
}

private func inputComponents(viewportClass: ViewportClass, state: GallerySurfaceState): Unit {
    VStack {
        categoryHeader("Inputs", "Bound selection, editable text and animated value changes")
        specimen("Checkbox / Switch", "cui.Checkbox + cui.Switch") {
            FlowRow {
                Checkbox("Build checks", state.checkboxEnabled).key("gallery-checkbox")
                Switch("Notifications", state.notificationsEnabled).key("gallery-switch")
            }.spacing(18.vp)
        }
        specimen("RadioButton", "cui.RadioButton") {
            FlowRow {
                RadioButton("Basic", state.selectedChoice, 0).key("gallery-radio-basic")
                RadioButton("Standard", state.selectedChoice, 1).key("gallery-radio-standard")
                RadioButton("Full", state.selectedChoice, 2).key("gallery-radio-full")
            }.spacing(14.vp)
        }
        specimen("Slider / Stepper", "cui.Slider + cui.Stepper") {
            match (viewportClass) {
                case ViewportClass.Compact => VStack {
                    Slider(state.sliderValue, key: "gallery-slider").width(300.vp)
                    Stepper(state.stepperValue, key: "gallery-stepper", lower: 0, upper: 9)
                }.spacing(10.vp).hug(); ()
                case _ => HStack {
                    Slider(state.sliderValue, key: "gallery-slider").width(260.vp)
                    Stepper(state.stepperValue, key: "gallery-stepper", lower: 0, upper: 9)
                }.spacing(18.vp).hug(); ()
            }
        }
        specimen("Picker / Rating", "cui.Picker + cui.Rating") {
            FlowRow {
                Picker(["Basic", "Standard", "Full"], state.pickerValue, key: "gallery-picker")
                Rating(state.rating, key: "gallery-rating")
            }.spacing(18.vp)
        }
        specimen("TextField / ComboBox", "cui.TextField + cui.ComboBox") {
            match (viewportClass) {
                case ViewportClass.Compact => VStack {
                    TextField(state.fieldText, key: "gallery-text-field").width(300.vp)
                    ComboBox(state.comboText, ["CangHui", "Desktop App", "Tool Panel", "Media View"],
                        key: "gallery-combo-box").width(300.vp)
                }.spacing(10.vp).hug(); ()
                case _ => FlowRow {
                    TextField(state.fieldText, key: "gallery-text-field").width(280.vp)
                    ComboBox(state.comboText, ["CangHui", "Desktop App", "Tool Panel", "Media View"],
                        key: "gallery-combo-box").width(280.vp)
                }.spacing(12.vp); ()
            }
        }
        specimen("TextArea", "cui.TextArea") {
            TextArea(state.notesText, key: "gallery-text-area").height(130.vp)
        }
        specimen("Dropdown", "cui.Dropdown") {
            Dropdown(["Basic motion", "Standard motion", "Full motion"], state.dropdownValue,
                key: "gallery-dropdown")
        }
    }.spacing(14.vp).padding(2.vp)
}

private func navigationComponents(state: GallerySurfaceState): Unit {
    VStack {
        categoryHeader("Navigation", "Location, progress and disclosure components")
        specimen("SegmentedControl", "cui.SegmentedControl") {
            SegmentedControl(["Overview", "Details", "History"], state.segment,
                key: "gallery-navigation-segments")
        }
        specimen("TabView", "cui.TabView") {
            TabView(["Catalogue", "Contract"], state.tab, key: "gallery-tabs") {
                Panel {
                    VStack {
                        Label("Catalogue page")
                        Label("Each tab owns an ordinary widget subtree.", muted: true).wrap()
                    }.spacing(6.vp).padding(12.vp)
                }
                Panel {
                    VStack {
                        Label("Contract page")
                        Label("Selection, focus and the animated indicator share one bound state.", muted: true)
                            .wrap()
                    }.spacing(6.vp).padding(12.vp)
                }
            }.height(150.vp)
        }
        specimen("Breadcrumb", "cui.Breadcrumb") {
            Breadcrumb(["CUI", "Navigation", "Motion", "Current"], maxItems: 4,
                clickable: true, historyShow: true, history: Some(state.breadcrumbIndex),
                onSelect: {_ => ()}, key: "gallery-breadcrumb")
        }
        specimen("Pagination", "cui.Pagination") {
            Pagination(8, state.page, key: "gallery-pagination")
        }
        specimen("StepIndicator", "cui.StepIndicator") {
            VStack {
                StepIndicator(["Pull", "Merge", "Prove", "Ship"], state.step.value,
                    onSelect: {index => state.step.value = index}, key: "gallery-steps")
                    .animation(AnimationSpec.automatic(duration: Motion.slow, easing: Motion.standard))
                HStack {
                    Button("Previous", {=> state.step.value = max(0, state.step.value - 1)})
                        .key("gallery-steps-previous")
                    Button("Next", {=> state.step.value = min(3, state.step.value + 1)}, role: ButtonRole.Primary)
                        .key("gallery-steps-next")
                }.spacing(10.vp).hug()
            }.spacing(10.vp).hug()
        }
        specimen("Accordion", "cui.Accordion") {
            Accordion([
                AccordionSection("Interaction contract") {=>
                    Label("Press inside, move-out cancellation, and release-inside activation share one route.",
                        muted: true).wrap()
                },
                AccordionSection("Motion contract") {=>
                    Label("Basic, Standard and Full select automatic expression while explicit timings remain exact.",
                        muted: true).wrap()
                },
                AccordionSection("Platform boundary") {=>
                    Label("Native rendering and host services remain adapter-owned.", muted: true).wrap()
                }
            ], single: true, initiallyExpanded: [0], key: "gallery-accordion")
        }
    }.spacing(14.vp).padding(2.vp)
}

/** Applies the final-index move contract emitted by `ReorderableList`. */
public func galleryItemsMoved(items: Array<String>, from: Int64, to: Int64): Array<String> {
    if (from < 0 || to < 0 || from >= items.size || to >= items.size || from == to) {
        return items
    }
    Array<String>(items.size, {index =>
        if (from < to) {
            if (index < from || index > to) {
                items[index]
            } else if (index == to) {
                items[from]
            } else {
                items[index + 1]
            }
        } else {
            if (index < to || index > from) {
                items[index]
            } else if (index == to) {
                items[from]
            } else {
                items[index - 1]
            }
        }
    })
}

private func dataComponents(state: GallerySurfaceState): Unit {
    let rows = [
        ["CangHui", "GUI", "Ready"],
        ["Sample App", "Consumer", "Active"],
        ["Gallery Kit", "Package", "Verified"]
    ]
    let tree = [
        TreeNode("src", "src", icon: IconName.OpenFolder, children: [
            TreeNode("src/main", "main.cj", icon: IconName.NewDocument),
            TreeNode("src/views", "views.cj", icon: IconName.NewDocument)
        ]),
        TreeNode("packages", "packages", icon: IconName.OpenFolder, children: [
            TreeNode("packages/gallery", "gallery-components", icon: IconName.OpenFolder)
        ])
    ]
    VStack {
        categoryHeader("Data", "Selectable collections, structured records and stable item identity")
        specimen("ListView", "cui.ListView") {
            ListView(["Overview", "Components", "Platforms", "Verification"], state.listSelection,
                key: "gallery-list-view").height(170.vp)
        }
        specimen("Table", "cui.Table") {
            Table([
                TableColumn("Project", 140.0),
                TableColumn("Surface", 90.0),
                TableColumn("State", 100.0)
            ], rows, state.tableSelection, key: "gallery-table").height(190.vp)
        }
        specimen("TreeView", "cui.TreeView") {
            TreeView(tree, state.treeSelection, initiallyExpanded: ["src", "packages"],
                key: "gallery-tree").height(190.vp)
        }
        specimen("ReorderableList", "cui.ReorderableList") {
            let items = state.reorderItems.value
            ReorderableList.of(items, 44.0, {from, to =>
                state.reorderItems.value = galleryItemsMoved(state.reorderItems.value, from, to)
            }, spacing: 6.0, key: {item => item}, id: "gallery-reorder") {
                item => HStack {
                    Label(item)
                    Spacer()
                    Badge("drag", kind: BadgeKind.Info)
                }.padding(8.vp)
            }
        }
        specimen("RichText", "cui.RichText + cui.RichSpan") {
            RichText([
                RichSpan.icon(IconName.Process),
                RichSpan.text(" Rich text supports ").bold(),
                RichSpan.text("per-span style").italic(),
                RichSpan.muted(" and a clickable run: "),
                RichSpan.text(if (state.richLinkActivated.value) { "activated" } else { "activate" })
                    .underline()
                    .onTap({=> state.richLinkActivated.value = true})
            ], key: "gallery-rich-text")
        }
    }.spacing(14.vp).padding(2.vp)
}

private func layoutComponents(state: GallerySurfaceState): Unit {
    let tiles = Array<String>(12, {index => "Tile ${index + 1}"})
    VStack {
        categoryHeader("Layout", "Foundational composition, stable identity and virtualized collections")
        specimen("Label / Divider / Spacer / Flexible", "cui.Label + cui.Divider + cui.Spacer + cui.Flexible") {
            VStack {
                Label("Foundation row", fontSize: 16.fp)
                Divider()
                HStack {
                    Flexible(weight: 2.0) { Badge("2 shares", kind: BadgeKind.Accent) }
                    Spacer()
                    Flexible { Badge("1 share", kind: BadgeKind.Info) }
                }.spacing(8.vp).hug()
            }.spacing(8.vp).hug()
        }
        specimen("VStack / HStack / ZStack / FlowRow / Grid / Panel", "cui layout primitives") {
            Grid(2) {
                Panel {
                    VStack {
                        Label("VStack")
                        Label("vertical", muted: true)
                    }.spacing(4.vp).padding(10.vp)
                }
                Panel {
                    HStack {
                        Badge("H", kind: BadgeKind.Accent)
                        Label("HStack")
                    }.spacing(8.vp).hug().padding(10.vp)
                }
                Panel {
                    ZStack {
                        CanvasWidget({renderer, frame =>
                            renderer.fill(frame, Color(232, 239, 250))
                            renderer.line(frame.x + 16.0, frame.centerY(), frame.right() - 16.0,
                                frame.centerY(), Color(98, 129, 184))
                        }).height(64.vp)
                        Badge("ZStack", kind: BadgeKind.Accent).width(104.vp).height(34.vp)
                    }.height(64.vp)
                }
                Panel {
                    FlowRow {
                        Badge("Flow", kind: BadgeKind.Success)
                        Badge("wraps", kind: BadgeKind.Warning)
                        Badge("items", kind: BadgeKind.Info)
                    }.spacing(6.vp).padding(10.vp)
                }
            }.spacing(10.vp)
        }
        specimen("Keyed / ForEach / ForEachIndexed", "cui.Keyed + cui.ForEach") {
            VStack {
                Keyed("gallery-keyed-foundation") {
                    Label("Keyed subtree keeps local identity stable.", muted: true).wrap()
                }
                FlowRow {
                    ForEach(["Button", "Table", "Tree"], key: {item => "gallery-each-${item}"}) {
                        item => Badge(item, kind: BadgeKind.Info)
                    }
                    ForEachIndexed(["A", "B", "C"]) {
                        index, item => Badge("${index}:${item}", kind: BadgeKind.Accent)
                    }
                }.spacing(6.vp)
            }.spacing(8.vp).hug()
        }
        specimen("ScrollView", "cui.ScrollView") {
            ScrollView(key: "gallery-inner-scroll") {
                VStack {
                    for (i in 0..8) {
                        Label("Scrollable row ${i + 1}")
                    }
                }.spacing(6.vp).padding(8.vp)
            }.height(120.vp)
        }
        specimen("LazyColumn", "cui.LazyColumn") {
            LazyColumn(40, 42.0, spacing: 4.0, id: "gallery-lazy-column") {
                index => Panel { Label("Virtual row ${index + 1}").padding(8.vp) }
            }.height(150.vp)
        }
        specimen("LazyRow", "cui.LazyRow") {
            LazyRow(30, 132.0, spacing: 8.0, id: "gallery-lazy-row") {
                index => Panel {
                    VStack {
                        Label("Item ${index + 1}")
                        Label("virtual", muted: true)
                    }.spacing(4.vp).padding(10.vp)
                }
            }.height(100.vp)
        }
        specimen("LazyList", "cui.LazyList") {
            LazyList(30, {index => 42.0 + Float32(index % 2) * 12.0}, spacing: 4.0,
                id: "gallery-lazy-list") {
                index => Panel { Label("Variable row ${index + 1}").padding(8.vp) }
            }.height(160.vp)
        }
        specimen("LazyGrid", "cui.LazyGrid") {
            LazyGrid(tiles, 3, 74.0, spacing: 8.0, columnSpacing: 8.0, id: "gallery-lazy-grid") {
                item => Panel { Label(item).padding(8.vp) }
            }.height(180.vp)
        }
        specimen("SplitView", "cui.SplitView") {
            SplitView(axis: Axis.Horizontal, ratio: state.splitRatio, minFirst: 110.0, minSecond: 150.0,
                key: "gallery-split", first: {=>
                    Panel { Label("Navigator").padding(12.vp) }
                }) {
                => Panel {
                    VStack {
                        Label("Detail")
                        Label("Drag the divider or use arrow keys.", muted: true).wrap()
                    }.spacing(6.vp).padding(12.vp)
                }
            }.height(170.vp)
        }
        specimen("Reveal", "cui.Reveal") {
            VStack {
                Button(if (state.revealOpen.value) { "Collapse" } else { "Expand" },
                    {=> state.revealOpen.value = !state.revealOpen.value}, role: ButtonRole.Primary)
                    .key("gallery-reveal-toggle")
                Reveal(shown: state.revealOpen.value, key: "gallery-reveal", duration: 280,
                    easing: Easing.EaseInOutQuad) {
                    Panel {
                        Label("Reveal animates its own measured height without moving the outer scroll anchor.",
                            muted: true).wrap().padding(12.vp)
                    }
                }
            }.spacing(8.vp).hug()
        }
    }.spacing(14.vp).padding(2.vp)
}

private func feedbackComponents(state: GallerySurfaceState): Unit {
    VStack {
        categoryHeader("Feedback", "Progress, menus, modal focus and transient status")
        specimen("ProgressBar / ProgressRing", "cui.ProgressBar + cui.ProgressRing") {
            HStack {
                ProgressRing(state.overviewProgress.value, diameter: 68.0, thickness: 7.0)
                VStack {
                    Label("Coverage ${Int64(state.overviewProgress.value * 100.0)}%")
                    ProgressBar(state.overviewProgress)
                }.spacing(8.vp)
            }.spacing(18.vp).hug()
        }
        specimen("MenuBar", "cui.MenuBar") {
            MenuBar([
                Menu("File", [
                    MenuItem("New", {=> state.toaster.show("New command selected")}, shortcut: "Cmd+N"),
                    MenuItem("Open", {=> state.toaster.show("Open command selected")}, shortcut: "Cmd+O"),
                    MenuItem.separator(),
                    MenuItem("Disabled", {=> ()}, enabled: false)
                ]),
                Menu("View", [
                    MenuItem("Refresh", {=> state.toaster.show("View refreshed", kind: ToastKind.Success)})
                ])
            ], key: "gallery-menu-bar")
        }
        specimen("ContextMenu", "cui.ContextMenu") {
            ContextMenu(items: [
                MenuItem("Inspect", {=> state.toaster.show("Inspect selected")}),
                MenuItem("Duplicate", {=> state.toaster.show("Duplicate selected")}),
                MenuItem.separator(),
                MenuItem("Delete", {=> state.toaster.show("Delete requested", kind: ToastKind.Warning)})
            ], key: "gallery-context-menu") {
                Panel {
                    HStack {
                        Icon(IconName.Process, size: 20.vp)
                        Label("Right-click this surface")
                    }.spacing(8.vp).hug().padding(14.vp)
                }
            }
        }
        specimen("Modal", "cui.Modal") {
            Button("Open modal", {=> state.modalOpen.value = true}, role: ButtonRole.Primary)
                .key("gallery-modal-open")
        }
        specimen("Toaster / ToastLayer", "cui.Toaster + cui.ToastLayer") {
            FlowRow {
                Button("Info", {=> state.toaster.show("Catalogue information")})
                Button("Success", {=> state.toaster.show("Verification passed", kind: ToastKind.Success)})
                Button("Warning", {=> state.toaster.show("Review this state", kind: ToastKind.Warning)})
                Button("Error", {=> state.toaster.show("Example failure", kind: ToastKind.Error)},
                    role: ButtonRole.Danger)
            }.spacing(8.vp)
        }
    }.spacing(14.vp).padding(2.vp)
}

private func dateMediaComponents(state: GallerySurfaceState): Unit {
    let date = state.selectedDate.value
    VStack {
        categoryHeader("Date & Media", "Calendar and clock inputs plus retained bitmap and immediate drawing")
        specimen("DatePicker / TimePicker", "cui.DatePicker + cui.TimePicker") {
            FlowRow {
                VStack {
                    Label("Date", muted: true)
                    DatePicker(state.selectedDate, key: "gallery-date-picker")
                    Label("${date.year}-${date.month}-${date.day}", muted: true)
                }.spacing(6.vp).hug()
                VStack {
                    Label("Time", muted: true)
                    TimePicker(state.selectedTime, minuteStep: 5, key: "gallery-time-picker")
                    Label(state.selectedTime.value.format(), muted: true)
                }.spacing(6.vp).hug()
            }.spacing(20.vp)
        }
        specimen("ImageView", "cui.ImageView") {
            ImageView("screenshots/layout-desktop.png", fit: ImageFit.Contain,
                preferredHeight: 190.vp).height(190.vp)
        }
        specimen("CanvasWidget", "cui.CanvasWidget") {
            CanvasWidget({renderer, frame =>
                renderer.fill(frame, Color(244, 247, 252))
                renderer.fill(Rect(frame.x + 18.0, frame.y + 18.0, frame.w * 0.42, frame.h - 36.0),
                    Color(46, 112, 225))
                renderer.line(frame.x + frame.w * 0.52, frame.y + 28.0,
                    frame.right() - 22.0, frame.bottom() - 28.0, Color(228, 91, 78))
                renderer.line(frame.x + frame.w * 0.52, frame.bottom() - 28.0,
                    frame.right() - 22.0, frame.y + 28.0, Color(228, 91, 78))
                renderer.fillCircle(frame.x + frame.w * 0.74, frame.centerY(), 28.0, Color(36, 171, 112))
            }).height(170.vp)
        }
    }.spacing(14.vp).padding(2.vp)
}

private func symbolComponents(): Unit {
    VStack {
        categoryHeader("Symbols", "Provider-neutral built-in names and Icon compatibility")
        specimen("Symbol", "cui.Symbol") {
            FlowRow {
                symbolSpecimen("Save", SymbolName("save", provider: "builtin"))
                symbolSpecimen("Refresh", SymbolName("refresh", provider: "builtin"))
                symbolSpecimen("Delete", SymbolName("trash", provider: "builtin"))
                symbolSpecimen("RTL", SymbolName("arrow-right", provider: "builtin"),
                    direction: SymbolDirection.RightToLeft)
            }.spacing(14.vp)
        }
        specimen("Icon compatibility", "cui.Icon + cui.IconButton") {
            FlowRow {
                Icon(SymbolName("save", provider: "builtin"), size: 24.vp)
                Icon(SymbolName("refresh", provider: "builtin"), size: 24.vp)
                IconButton(IconName.Refresh, label: Some("Refresh")) {=> ()}
            }.spacing(12.vp)
        }
    }.spacing(14.vp).padding(2.vp)
}

private func symbolSpecimen(label: String, name: SymbolName,
    variant!: SymbolVariant = SymbolVariant.Outlined,
    direction!: SymbolDirection = SymbolDirection.Inherit,
    detail!: String = ""): Unit {
    VStack {
        Symbol(name, size: 30.vp, weight: 520.0, variant: variant,
            direction: direction, accessibilityLabel: label)
        Label(label)
        Label(if (detail.isEmpty()) { name.qualified() } else { detail }, muted: true).wrap()
    }.spacing(4.vp).hug().width(128.vp)
}

private func categoryHeader(title: String, description: String): Unit {
    VStack {
        Label(title, fontSize: 19.fp)
        Label(description, muted: true).wrap()
    }.spacing(3.vp).hug()
}

private func specimen(title: String, api: String, body: () -> Unit): Unit {
    VStack {
        HStack {
            Label(title, fontSize: 16.fp)
            Spacer()
            Badge(api, kind: BadgeKind.Info)
        }.hug()
        body()
        Divider()
    }.spacing(9.vp).hug()
}
