/// Single registry of every route. Path and name are required constructor
/// arguments, so a page can't exist without both. Names must be unique
/// (go_router asserts on duplicates).
enum PAGES {
  notices('/', 'NOTICES');

  const PAGES(this.screenPath, this.screenName);

  final String screenPath;
  final String screenName;
}
