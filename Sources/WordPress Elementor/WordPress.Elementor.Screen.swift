#if Elementor
    public import WordPress

    extension WordPress.Elementor {
        @frozen public enum Screen: String, Hashable, Sendable, CaseIterable {
            case desktop
            case tablet
            case mobile
        }
    }
#endif
