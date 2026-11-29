Column(
  children: [
    const Header(),
    if (isLoggedIn) const WelcomeBanner(),
    for (final book in books) BookTile(book: book),
    ...footerWidgets,
  ],
)
