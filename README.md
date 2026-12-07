# DjVu Reader for macOS

[English](#english) · [ქართული](#ქართული) · [Русский](#русский)

---

## English

**DjVu Reader** is a small, fast, native macOS app for reading DjVu documents (`.djvu`, `.djv`). It is built with Swift/AppKit on top of [DjVuLibre](https://djvu.sourceforge.net/), and the library ships inside the app, so you don't need to install anything else.

### Features
- Opens single-page and multi-page DjVu files, with several documents in tabs
- Continuous scrolling, with pages rendered sharply on Retina screens
- Zoom: fit width, fit page, actual size, zoom in/out, trackpad pinch
- Full-text search in the hidden (OCR) text layer, with highlighted matches and next/previous match
- Copies the text of the current page
- Reopens each file at the page where you stopped
- Lets you open files from Finder (double-click), Open Recent and drag onto the Dock icon

### Download
Download `DjVu-Reader.zip` from [Releases](../../releases), unzip it and move **DjVu Reader.app** to *Applications*.
The app is not notarized, so on first launch **right-click the app → Open → Open**. You can also run:
```bash
xattr -dr com.apple.quarantine "/Applications/DjVu Reader.app"
```
Requires macOS 26 (Tahoe) or later on Apple Silicon (M1 or newer). For older macOS, build from source on that Mac.

### Keyboard shortcuts
| Action | Shortcut |
|---|---|
| Open | ⌘O |
| Find / next / previous | ⌘F / ⌘G / ⇧⌘G |
| Next / previous page | ⌘↓ / ⌘↑, → / ← |
| First / last page | ⌥⌘↑ / ⌥⌘↓ |
| Go to page | ⌥⌘G |
| Zoom in / out / actual size | ⌘= / ⌘− / ⌘0 |
| Fit width / fit page | ⌘9 / ⌘8 |
| Copy page text | ⇧⌘C |

### Build from source
```bash
brew install djvulibre
./build.sh            # → build/DjVu Reader.app
```
Needs the Xcode command line tools (Swift 5.9+).

---

## ქართული

**DjVu Reader** არის პატარა, სწრაფი macOS აპლიკაცია DjVu დოკუმენტების (`.djvu`, `.djv`) წასაკითხად. აპლიკაცია დაწერილია Swift/AppKit-ზე და იყენებს [DjVuLibre](https://djvu.sourceforge.net/) ბიბლიოთეკას. ბიბლიოთეკა აპლიკაციაშივეა ჩაშენებული, ამიტომ დამატებით არაფრის დაყენება არ გჭირდებათ.

### შესაძლებლობები
- ხსნის ერთ- და მრავალგვერდიან DjVu ფაილებს, რამდენიმე დოკუმენტს ჩანართებში
- გვერდების უწყვეტი გადახვევა, Retina ეკრანზე მკვეთრი გამოსახულებით
- მასშტაბი: სიგანეზე მორგება, მთელ გვერდზე მორგება, რეალური ზომა, გადიდება/დაპატარავება, თითებით მასშტაბირება
- ტექსტის ძებნა ფარულ (OCR) ტექსტურ ფენაში, ნაპოვნი სიტყვების მონიშვნით და შემდეგ/წინა დამთხვევაზე გადასვლით
- მიმდინარე გვერდის ტექსტის კოპირება
- თითოეულ ფაილს ხსნის იმ გვერდზე, სადაც კითხვა შეწყვიტეთ
- ფაილები იხსნება Finder-იდან (ორმაგი დაწკაპუნებით), „ბოლოს გახსნილიდან“ და Dock-ის ხატულაზე გადატანით

### ჩამოტვირთვა
ჩამოტვირთეთ `DjVu-Reader.zip` [Releases](../../releases) გვერდიდან, გახსენით არქივი და გადაიტანეთ **DjVu Reader.app** *Applications* საქაღალდეში.
აპლიკაცია Apple-ის მიერ დამოწმებული (notarized) არ არის, ამიტომ პირველად გახსნისას **დააწკაპუნეთ მარჯვენა ღილაკით → Open → Open**. ასევე შეგიძლიათ გაუშვათ:
```bash
xattr -dr com.apple.quarantine "/Applications/DjVu Reader.app"
```
საჭიროა macOS 26 (Tahoe) ან უფრო ახალი ვერსია და Apple Silicon (M1 ან უფრო ახალი) პროცესორი. ძველი macOS-ისთვის ააწყვეთ აპლიკაცია წყაროს კოდიდან იმავე კომპიუტერზე.

### კლავიატურის მალსახმობები
| მოქმედება | მალსახმობი |
|---|---|
| გახსნა | ⌘O |
| ძებნა / შემდეგი / წინა | ⌘F / ⌘G / ⇧⌘G |
| შემდეგი / წინა გვერდი | ⌘↓ / ⌘↑, → / ← |
| პირველი / ბოლო გვერდი | ⌥⌘↑ / ⌥⌘↓ |
| გვერდზე გადასვლა | ⌥⌘G |
| გადიდება / დაპატარავება / რეალური ზომა | ⌘= / ⌘− / ⌘0 |
| სიგანეზე / გვერდზე მორგება | ⌘9 / ⌘8 |
| გვერდის ტექსტის კოპირება | ⇧⌘C |

### აწყობა წყაროს კოდიდან
```bash
brew install djvulibre
./build.sh            # → build/DjVu Reader.app
```
საჭიროა Xcode-ის ბრძანების ხაზის ინსტრუმენტები (Swift 5.9+).

---

## Русский

**DjVu Reader** — небольшое и быстрое нативное приложение для macOS, которое открывает документы DjVu (`.djvu`, `.djv`). Оно написано на Swift/AppKit и использует библиотеку [DjVuLibre](https://djvu.sourceforge.net/). Библиотека встроена в приложение, поэтому ничего дополнительно устанавливать не нужно.

### Возможности
- Открывает одно- и многостраничные файлы DjVu, несколько документов во вкладках
- Непрерывная прокрутка, чёткая отрисовка страниц на экранах Retina
- Масштаб: по ширине, по странице, реальный размер, увеличение/уменьшение, жест щипка на трекпаде
- Полнотекстовый поиск по скрытому текстовому слою (OCR) с подсветкой совпадений и переходом к следующему/предыдущему
- Копирует текст текущей страницы
- Открывает каждый файл на той странице, где вы остановились
- Открывает файлы из Finder (двойной щелчок), через «Недавние» и перетаскиванием на значок в Dock

### Загрузка
Скачайте `DjVu-Reader.zip` со страницы [Releases](../../releases), распакуйте архив и переместите **DjVu Reader.app** в папку *Программы*.
Приложение не нотаризовано Apple, поэтому при первом запуске **щёлкните по нему правой кнопкой → Открыть → Открыть**. Можно также выполнить:
```bash
xattr -dr com.apple.quarantine "/Applications/DjVu Reader.app"
```
Нужна macOS 26 (Tahoe) или новее и процессор Apple Silicon (M1 или новее). Для более старых версий macOS соберите приложение из исходников на этом же Mac.

### Сочетания клавиш
| Действие | Сочетание |
|---|---|
| Открыть | ⌘O |
| Найти / следующее / предыдущее | ⌘F / ⌘G / ⇧⌘G |
| Следующая / предыдущая страница | ⌘↓ / ⌘↑, → / ← |
| Первая / последняя страница | ⌥⌘↑ / ⌥⌘↓ |
| Перейти к странице | ⌥⌘G |
| Увеличить / уменьшить / реальный размер | ⌘= / ⌘− / ⌘0 |
| По ширине / по странице | ⌘9 / ⌘8 |
| Копировать текст страницы | ⇧⌘C |

### Сборка из исходников
```bash
brew install djvulibre
./build.sh            # → build/DjVu Reader.app
```
Нужны инструменты командной строки Xcode (Swift 5.9+).

---

## License
GPL-3.0. DjVu Reader links against DjVuLibre (GPL-2.0-or-later), which is included in the app bundle.
