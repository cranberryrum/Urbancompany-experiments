import CoreText
import SwiftUI

enum OpenSauceOneFont {
    private static let folderURL = URL(
        fileURLWithPath: "/Users/adityakolte_1/Desktop/dynamicconcepts/open-sauce-one",
        isDirectory: true
    )

    static let regular = register("OpenSauceOne-Regular.ttf")
    static let semibold = register("OpenSauceOne-SemiBold.ttf")
    static let bold = register("OpenSauceOne-Bold.ttf")

    static func preload() {
        _ = regular
        _ = semibold
        _ = bold
    }

    private static func register(_ filename: String) -> String {
        let url = folderURL.appendingPathComponent(filename)

        guard
            let provider = CGDataProvider(url: url as CFURL),
            let cgFont = CGFont(provider),
            let postScriptName = cgFont.postScriptName as String?
        else {
            return filename.replacingOccurrences(of: ".ttf", with: "")
        }

        var registrationError: Unmanaged<CFError>?
        CTFontManagerRegisterGraphicsFont(cgFont, &registrationError)
        return postScriptName
    }
}

extension Font {
    static func openSauceRegular(size: CGFloat) -> Font {
        .custom(OpenSauceOneFont.regular, size: size)
    }

    static func openSauceSemibold(size: CGFloat) -> Font {
        .custom(OpenSauceOneFont.semibold, size: size)
    }

    static func openSauceBold(size: CGFloat) -> Font {
        .custom(OpenSauceOneFont.bold, size: size)
    }
}
