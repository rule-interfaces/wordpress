#if Elementor
    public import WordPress

    extension WordPress.Elementor {
        @frozen public enum Screen: String, Hashable, CaseIterable {
            case desktop
            case tablet
            case mobile
        }
    }
#endif
