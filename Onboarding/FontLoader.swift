import CoreText
import Foundation

enum FontLoader {

    private static let fontFiles: [String] = [
        "Fonts/Geist/Geist-Regular.otf",
        "Fonts/Geist/Geist-Medium.otf",
        "Fonts/Geist/Geist-SemiBold.otf",
        "Fonts/Geist/Geist-Bold.otf",
        "Fonts/Geist/Geist-Light.otf",
        "Fonts/Geist/Geist-Thin.otf",
        "Fonts/Geist/Geist-UltraLight.otf",
        "Fonts/Geist/Geist-Black.otf",
        "Fonts/Geist/Geist-UltraBlack.otf",
        "Fonts/Geist/GeistVariableVF.ttf",
        "Fonts/Libre_Baskerville/LibreBaskerville-Regular.ttf",
        "Fonts/Libre_Baskerville/LibreBaskerville-Bold.ttf",
        "Fonts/Libre_Baskerville/LibreBaskerville-Italic.ttf",
    ]

    static func registerAll() {
        for relativePath in fontFiles {
            guard let url = Bundle.main.url(forResource: relativePath, withExtension: nil)
                    ?? Bundle.main.url(
                        forResource: (relativePath as NSString).lastPathComponent,
                        withExtension: nil
                    )
            else {
                continue
            }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }
}
