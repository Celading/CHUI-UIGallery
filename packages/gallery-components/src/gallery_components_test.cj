package canghui_gallery_components

import cui.{ComponentCompatibility, HostPlatform, HostProfile, SymbolName, Symbols}

@Test
func galleryPackageIsPlatformNeutral(): Unit {
    let descriptor = GalleryComponentPackage().descriptor()
    @Expect(descriptor.id, "canghui.gallery.common")
    match (descriptor.compatibility(HostProfile(HostPlatform.Android))) {
        case ComponentCompatibility.Compatible => @Expect(true)
        case _ => @Fail("The gallery package should remain common-source.")
    }
}

@Test
func gallerySurfaceStateCanBeOwnedByAnyHost(): Unit {
    let state = GallerySurfaceState()
    state.selectedSection.value = 2
    state.notificationsEnabled.value = false
    state.rating.value = 5
    state.page.value = 4
    @Expect(state.selectedSection.value, 2)
    @Expect(state.notificationsEnabled.value, false)
    @Expect(state.rating.value, 5)
    @Expect(state.page.value, 4)
}

@Test
func galleryUsesProviderNeutralBuiltInSymbols(): Unit {
    @Expect(Symbols.resolve(SymbolName("save", provider: "builtin")).resolved.qualified(), "builtin.save")
    @Expect(Symbols.resolve(SymbolName("refresh", provider: "builtin")).resolved.qualified(), "builtin.refresh")
}

@Test
func galleryCatalogueIsNamedAndStable(): Unit {
    let sections = gallerySections()
    @Expect(sections.size, 8)
    @Expect(galleryComponentCount(), 60)
    @Expect(gallerySectionIndex("selection"), 1)
    @Expect(gallerySectionIndex("temporal"), 6)
    @Expect(gallerySectionIndex("symbol"), 7)
    let inventory = galleryCatalogueInventory()
    @Expect(inventory.contains("actions|Actions|5|Button,IconButton,Chip,Badge,Tooltip"))
    @Expect(inventory.contains("layout|Layout|20|Label,Divider,Spacer"))
    @Expect(inventory.contains("date-media|Date & Media|4|DatePicker,TimePicker,ImageView,CanvasWidget"))
}

@Test
func galleryReorderContractMovesToFinalIndex(): Unit {
    let items = ["Design", "Build", "Verify", "Publish"]
    let forward = galleryItemsMoved(items, 0, 2)
    @Expect(forward[0], "Build")
    @Expect(forward[1], "Verify")
    @Expect(forward[2], "Design")
    let backward = galleryItemsMoved(items, 3, 1)
    @Expect(backward[0], "Design")
    @Expect(backward[1], "Publish")
    @Expect(backward[2], "Build")
    @Expect(backward[3], "Verify")
}
