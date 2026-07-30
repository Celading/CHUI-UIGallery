package canghui_gallery_components

public class GallerySectionDescriptor {
    public let key: String
    public let title: String
    public let summary: String
    public let components: Array<String>

    public init(key: String, title: String, summary: String, components: Array<String>) {
        this.key = key
        this.title = title
        this.summary = summary
        this.components = components
    }
}

public func gallerySections(): Array<GallerySectionDescriptor> {
    [
        GallerySectionDescriptor(
            "actions",
            "Actions",
            "Commands, compact actions and local interaction feedback",
            ["Button", "IconButton", "Chip", "Badge", "Tooltip"]
        ),
        GallerySectionDescriptor(
            "inputs",
            "Inputs",
            "Selection, editable text and bounded value entry",
            [
                "Checkbox", "Switch", "RadioButton", "Slider", "Stepper", "Picker", "Rating",
                "TextField", "TextArea", "ComboBox", "Dropdown"
            ]
        ),
        GallerySectionDescriptor(
            "navigation",
            "Navigation",
            "Sections, tabs, location history, paging and disclosure",
            ["SegmentedControl", "TabView", "Breadcrumb", "Pagination", "StepIndicator", "Accordion"]
        ),
        GallerySectionDescriptor(
            "data",
            "Data",
            "Lists, sortable tables, trees, reordering and rich inline content",
            ["ListView", "Table", "TreeView", "ReorderableList", "RichText"]
        ),
        GallerySectionDescriptor(
            "layout",
            "Layout",
            "Stacks, grids, scrolling, virtualization and animated composition",
            [
                "Label", "Divider", "Spacer", "VStack", "HStack", "ZStack", "FlowRow", "Grid",
                "Panel", "Flexible", "Keyed", "ForEach", "ForEachIndexed", "ScrollView",
                "LazyColumn", "LazyRow", "LazyList", "LazyGrid", "SplitView", "Reveal"
            ]
        ),
        GallerySectionDescriptor(
            "feedback",
            "Feedback",
            "Progress, menus, contextual commands, modal focus and transient status",
            ["ProgressBar", "ProgressRing", "MenuBar", "ContextMenu", "Modal", "Toaster", "ToastLayer"]
        ),
        GallerySectionDescriptor(
            "date-media",
            "Date & Media",
            "Calendar and time values plus bitmap and immediate drawing surfaces",
            ["DatePicker", "TimePicker", "ImageView", "CanvasWidget"]
        ),
        GallerySectionDescriptor(
            "symbols",
            "Symbols",
            "Provider-neutral built-in symbols and compatibility icons",
            ["Symbol", "Icon"]
        )
    ]
}

public func gallerySectionTitles(): Array<String> {
    let sections = gallerySections()
    Array<String>(sections.size, {index => sections[index].title})
}

public func gallerySectionIndex(key: String): Int64 {
    let normalized = match (key) {
        case "selection" | "input" => "inputs"
        case "media" | "temporal" => "date-media"
        case "symbol" => "symbols"
        case value => value
    }
    let sections = gallerySections()
    for (i in 0..sections.size) {
        if (sections[i].key == normalized) {
            return i
        }
    }
    0
}

public func galleryComponentCount(): Int64 {
    var count: Int64 = 0
    for (section in gallerySections()) {
        count += section.components.size
    }
    count
}

public func galleryCatalogueInventory(): String {
    let sections = gallerySections()
    var output = ""
    for (i in 0..sections.size) {
        let section = sections[i]
        if (i > 0) {
            output += "\n"
        }
        output += "${section.key}|${section.title}|${section.components.size}|"
        for (j in 0..section.components.size) {
            if (j > 0) {
                output += ","
            }
            output += section.components[j]
        }
    }
    output
}
