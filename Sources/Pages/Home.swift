import Foundation
import Ignite

struct Home: StaticPage {
    @Environment(\.articles) var articles
    var title = "Home"

    var body: some HTML {
        Text("Manny.Dev")
            .font(.title1)

        Text("Writing from abroad about Tech & Personal development")
            .font(.lead)
            .margin(.bottom, .large)

        Link("GitHub", target: "https://github.com/yukisekimi")
            .linkStyle(.button)
            .margin(.bottom, .large)

        Text("Recent posts")
            .font(.title2)

        ForEach(articles.all.prefix(5)) { article in
            ArticlePreview(for: article)
                .articlePreviewStyle(DatedPreviewStyle())
                .margin(.bottom, .medium)
        }
    }
}
