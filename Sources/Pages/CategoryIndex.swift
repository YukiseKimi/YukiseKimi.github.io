import Foundation
import Ignite

struct CategoryIndex: StaticPage {
    @Environment(\.articles) var articles
    var title: String
    var path: String
    var tagline: String
    var contentType: String

    var body: some HTML {
        Text(title)
            .font(.title1)

        Text(tagline)
            .font(.lead)
            .margin(.bottom, .large)

        ForEach(articles.typed(contentType)) { article in
            ArticlePreview(for: article)
                .articlePreviewStyle(DatedPreviewStyle())
                .margin(.bottom, .medium)
        }
    }
}
