import Foundation
import Ignite

@main
struct IgniteWebsite {
    static func main() async {
        var site = PersonalBlog()

        do {
            try await site.publish()
        } catch {
            print(error.localizedDescription)
        }
    }
}

struct PersonalBlog: Site {
    var name = "Manny Chau"
    var titleSuffix = " – Manny C."
    // Custom domain, served at the root so root-relative links work everywhere.
    // Assets/CNAME tells GitHub Pages to keep serving this domain.
    var url = URL(static: "https://mannychau.com")
    var author = "Manny C."
    var description = "Tech learnings and life abroad."

    var homePage = Home()
    var layout = MainLayout()

    var staticPages: [any StaticPage] {
        CategoryIndex(title: "Tech", path: "/tech",
                      tagline: "About my experience using technologies",
                      contentType: "tech")
        CategoryIndex(title: "Life", path: "/life",
                      tagline: "Notes and stories from my experience moving abroad.",
                      contentType: "life")
        About()
    }

    var articlePages: [any ArticlePage] {
        BlogPost()
    }

    var tagPage = Tags()
}
