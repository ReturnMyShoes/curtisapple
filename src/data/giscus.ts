// Giscus config — fill in every TODO from https://giscus.app after:
//   1. the GitHub repo exists and is public,
//   2. Discussions are enabled on it,
//   3. the giscus app is installed on it.
export const giscus = {
  repo: 'TODO-owner/curtisapple', // TODO: "<github-user>/curtisapple"
  repoId: 'TODO_REPO_ID', // TODO: from giscus.app
  category: 'TODO Guestbook', // TODO: Discussions category name (use an "Announcements"-type category)
  categoryId: 'TODO_CATEGORY_ID', // TODO: from giscus.app
  mapping: 'pathname',
  strict: '0',
  reactionsEnabled: '1',
  inputPosition: 'top',
  lang: 'en',
  loading: 'lazy',
  themeDark: 'dark',
  themeLight: 'light',
};
export const giscusConfigured = !Object.values(giscus).some((v) => String(v).includes('TODO'));
