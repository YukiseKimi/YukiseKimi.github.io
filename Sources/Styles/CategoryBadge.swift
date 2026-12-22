import Foundation
import Ignite

/// A coloured label for an article's category, taken from its content folder
/// (`Content/tech` → "Tech"). Returns nil for folders without a category.
func categoryBadge(for article: Article) -> Badge? {
    switch article.type {
    case "tech": Badge("Tech").role(.primary).badgeStyle(.subtleBordered)
    case "life": Badge("Life").role(.success).badgeStyle(.subtleBordered)
    default: nil
    }
}

extension Article {
    /// The `description:` front-matter field when present. Ignite itself always
    /// uses the first paragraph of the post, ignoring that field.
    var summary: String {
        metadata["description"] as? String ?? description
    }
}
