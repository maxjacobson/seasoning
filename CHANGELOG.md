# Changelog

As mentioned on [the credits page](/credits), this whole thing is open source, so feel free to check out [the repo](https://github.com/maxjacobson/seasoning) on GitHub.

But here's some highlights of when things happened.

1. **December 27, 2026** — When two search results have the same name (like the UK and US Taskmaster), each now shows a country code next to the year so you can pick the right one
1. **December 26, 2026** — Checking or unchecking an episode now updates your season progress without scrolling you back to the top of the page
1. **December 22, 2026** — Changing your password now signs you out everywhere else: when you set or change a password, any other browser or device that was signed in to your account has to sign in again, while the one you made the change from stays signed in. So if you change your password because you think someone else got into your account, they are locked out. If you have a password, you will need to sign in once more after this update
1. **December 22, 2026** — Changing your password now asks for your current one: if you already have a password, the change password page has a "Current password" field, and the change is only saved when it matches. Setting a password for the first time works as before
1. **December 22, 2026** — Tighter rules for formatting in reviews and notes to self: Markdown still works for headings, lists, links, quotes, tables, and code, but embedded images and raw HTML styling are no longer displayed. An embedded image could be used to quietly track who reads a review
1. **December 22, 2026** — Magic links now work only once: after a link from your email has signed you in or created your account, it stops working, so it can't be reused by someone who later finds it in your browser history. Links you haven't used still expire after 30 minutes
1. **November 24, 2026** — Control episode availability with a 7-day window: the per-show "available same day" checkbox is now a number from -3 to 3, so a show's episodes can show as available up to 3 days before their air date (like shows that drop early) or up to 3 days after (like shows that arrive in the US late). 0 means available on the air date, and existing "day after" settings became +1
1. **November 15, 2026** — Pin or hide watch providers: on a show's "Where to watch" page, each provider now has Pin and Hide buttons. Pinned providers (marked with a 📌) show up on the show's page and your shows list, so you can see at a glance where you like to watch; hover a logo to see what it means. Hidden providers stop cluttering the where-to-watch list. You can unpin or unhide any provider from the settings page. Pinned provider logos include a small "via JustWatch" attribution, which replaces the site-wide footer credit
1. **November 5, 2026** — Add "Watch now" to show notifications: when a "[Show] is back!" or "[Show] is here!" notification appears, you can now click "Watch now" to mark the show as currently watching, dismiss the notification, and jump straight to the show page
1. **November 1, 2026** — Clearer next-refresh timing on show pages: the FYI section now says roughly how long until the show's data will next be refreshed (e.g. "in 1 day"), based on the nightly refresh schedule, instead of "within 24 hours of [date]"
1. **October 10, 2026** — New "where to watch" pages for shows: every show page now links to a page listing where you can stream, rent, or buy it in the US, with provider logos (Netflix, AMC+, Apple TV, and friends). Availability data comes from JustWatch via TMDB, and is refreshed nightly along with the rest of the show data
1. **September 12, 2026** — Friendlier sign-in: if you're signed out and try to visit a page that requires signing in — your shows, a show's page, your settings, someone's stats, the pages only admins can see, and so on — you're now sent to the sign-in page with a "Please sign in to continue" message, instead of being shown a bare 401 error page
1. **May 19, 2026** — Control when new episodes show as available: on any show you've added, you can now configure whether new episodes show as available (red badge) on their air date or the following day. Useful when a show airs on broadcast or cable but only appears on your streaming service the next day — for example, Top Chef airs Tuesdays on Bravo but is only on Peacock on Wednesdays. The setting is per-show, defaults to same-day, and can be toggled with a checkbox on the show's page
1. **April 11, 2026** — Block unauthenticated visitors from show, season, and episode pages
1. **March 9, 2026** — Rename "waiting for more" status to "waiting": the status label now dynamically reads "Waiting for more" or "Waiting for debut" depending on whether you've watched any episodes of that show
1. **March 9, 2026** — Add snooze for show notifications: when a "[Show] is back!" or "[Show] is here!" notification appears, you can now snooze it for 1 week or 1 month. Snoozing dismisses the notification, moves the show back to "waiting for more", and suppresses re-notification until the snooze period ends. Snoozed shows display "snoozed Xd 💤" on their show page
1. **March 7, 2026** — Add PWA support: Seasoning can now be installed as an app on your phone or desktop. On Android/Chrome and desktop browsers, an "Install app" button will appear in the nav when your browser is ready. On iOS Safari, use Share → Add to Home Screen
1. **March 6, 2026** — Distinguish debuting shows from returning shows: when a show you've never watched has its first episodes become available, you'll now see a "[Show Name] is here!" notification instead of "[Show Name] is back!"
1. **March 3, 2026** — Stats filter is now part of the URL path: links like `/maxjacobson/stats/2026?filter=reviewed-in` are now `/maxjacobson/stats/reviewed-in/2026` (and likewise `/aired-in/2026`)
1. **January 31, 2026** — Show episode badges on your profile page: when viewing your own profile, you'll now see the red available episodes badge on your currently watching shows, matching the badges shown on the main shows list
1. **January 31, 2026** — Improve new content detection: shows marked as "waiting for more" will now transition to "next up" when new episodes are added to any non-skipped season, not just when entirely new seasons are released. This catches bonus episodes, specials, or newly-added content in older seasons
1. **January 19, 2026** — Add activity feed to shows page: see recent season reviews from people you follow in a sidebar widget. Shows the last 30 days of activity (up to 15 reviews) with season posters, author handles, and time stamps. Click posters to read full reviews, or handles/show titles to navigate. On mobile the feed appears above your shows list, on desktop it's a left sidebar
1. **December 24, 2025** — Add optional password authentication: users can now sign in with a password in addition to magic links. Passwords are completely optional and can be set during signup or added later in settings. Both authentication methods work simultaneously, providing flexibility while maintaining the passwordless option
1. **November 19, 2025** — Fix new season detection to respect your time zone: previously, checking for unwatched seasons used the server's time zone to determine if episodes had aired, which could incorrectly show episodes as available before they've actually aired in your location
1. **November 16, 2025** — Reserve vertical space for flash messages to prevent content shifting when navigating between pages with and without flash messages
1. **November 9, 2025** — Add ability to skip seasons: mark individual seasons as skipped to exclude them from progress calculations and available episodes badges. Perfect for jumping into a show at a specific season (like watching only the latest season of Dancing with the Stars). Skipped seasons hide their progress bars and disable episode checkboxes. Skipped seasons won't trigger "next up" notifications or status changes when new episodes are released
1. **November 8, 2025** — Redesigned seasons list on show page: replaced table layout with a responsive grid showing season posters with available episodes badges. Click any poster to view that season's details
1. **November 8, 2025** — Available episodes badge: Red notification badges now appear on show cards showing how many unwatched episodes are available to watch. Badges overhang the poster in the top-right corner like iOS app notifications. Shows "…" if 10+ episodes are available, and hover tooltips display the full count
1. **November 7, 2025** — Improved search experience: search now prioritizes results from your library first, and only hits the TMDB API if you need additional results. When your library has matching shows, you'll see a "Include results from TMDB" link at the bottom to expand the search
1. **November 3, 2025** — Improve new season checker to notify you when shows you've added (but haven't watched) finally have aired episodes
1. **October 31, 2025** — Episode checkbox now keeps you on the episode page instead of redirecting to the season page
1. **October 19, 2025** — Season review textareas now auto-expand to fit content as you type, matching the behavior of note-to-self textareas
1. **October 9, 2025** — Display season reviews in card format on season pages showing author username, star rating, and date instead of just date links
1. **October 6, 2025** — Add in-app notifications for returning shows: when the daily checker detects new seasons for shows you're waiting for or have finished, you'll see dismissible "[Show Name] is back!" banners on every page
1. **September 28, 2025** — Add collapsible note-to-self sections with clickable caret arrows for easier reading
1. **September 28, 2025** — Add Cmd+Enter (Mac) and Ctrl+Enter (Windows/Linux) keyboard shortcuts to submit forms when focused on textareas
1. **September 11, 2025** — Improve profile page design with horizontal navigation menu for reviews/stats links, friendlier join date formatting, and currently watching show count display
1. **September 6, 2025** — Add season progress bars to individual season pages showing percentage of episodes watched in that season
1. **September 6, 2025** — Add toggle to stats pages allowing users to view seasons reviewed during a year vs seasons that originally aired during a year, providing richer insights into viewing habits
1. **August 24, 2025** — Can mark episodes as seen from the episode show page
1. **August 24, 2025** — Add personal stats pages showing year-by-year review statistics with top 25 favorite seasons. Available at `/your-handle/stats` with year navigation.
1. **August 17, 2025** — Auto-link links in markdown text fields
1. **August 16, 2025** — Show "added by X people" counts on search page for shows that have already been imported
1. **August 16, 2025** — Apply consistent card-based design to shows index page
1. **July 14, 2025** — Add watch progress bars showing percentage of episodes watched for each show on both the shows index and individual show pages
1. **July 12, 2025** — Unified search and import experience: Search now queries TMDB directly and shows importable shows alongside imported ones, eliminating the separate import page
1. **July 9, 2025** — Show lock emoji on private reviews with tooltip explaining visibility
1. **July 9, 2025** — Add ability to edit season reviews (body, rating, visibility)
1. **July 8, 2025** — Improve design of reviews page to make it easier to scan (remove redundant author names, add visual separation, show dates, better layout)
1. **July 8, 2025** — Fix pagination on shows page so "Next" button only appears when there are actually more pages
1. **July 8, 2025** — Add pagination to your list of reviews
1. **April 13, 2025** — Admins can click "refresh now" button shows page
1. **April 13, 2025** — Remove ability to mark an entire season as seen from the seasons list on the show page
1. **April 13, 2025** — Remove "mutual followers" option from review visibility (it never worked) (sorry)
1. **February 27, 2025** — Allow searching by note to self, not just title
1. **February 27, 2025** — Show 30 shows/reviews per page instead of 10
1. **February 23, 2025** — Humans can unfollow each other
1. **February 17, 2025** — Start the process of removing React from the frontend
1. **July 30, 2023** — On show page, you can hover on the checkbox to see how many episodes have been watched for each season
1. **June 29, 2023** — Update data refresh so that shows which are ongoing will refresh daily, and shows that are complete will refresh every 1-2 weeks, ish
1. **June 25, 2023** — Blockquotes in rendered markdown are now styled as blockquotes, with a left border
1. **June 25, 2023** — Some more spacing between paragraphs in rendered markdown
1. **May 22, 2023** — Basic pagination on the "Your shows" page to only show 10 shows at a time
1. **May 22, 2023** — Humans can now remove a show from their "Your shows" list entirely. Seasoning will forget your "note to self" and the assigned status. It will still remember which episodes you've checked off that you've seen, and your season reviews.
1. **April 17, 2023** — Humans can optionally set a limit on how many shows they are currently watching
1. **March 31, 2023** — Show "last refreshed at" show data on season page and episode page
1. **February 23, 2023** — Automatically toggle shows from "waiting for more" to "next up" _only when there is a new episode available to watch_, not just when the season is announced.
1. **February 23, 2023** — Add some animation to the global loading ribbon
1. **February 23, 2023** — Show future episode air dates in a fainter gray text color in episodes list on season page
1. **February 21, 2023** — Fix bug where episode air dates could be off by a day
1. **February 19, 2023** — Display when show data was last refreshed from TMDB
1. **February 15, 2023** — Ignore "The" and "A" at start of titles when sorting shows
1. **February 11, 2023** — Display show first aired year on search page
1. **February 11, 2023** — Add more info links to TMDB
1. **January 13, 2023** — Display episode air date on episode page and season page
1. **January 13, 2023** — Made background refreshing of episodes more resilient, so if one show cannot refresh it doesn't prevent other shows from refreshing
1. **January 13, 2023** — Set up bugsnag for exception tracking for backend ruby errors
1. **January 7, 2023** — Change the default setting for new people who sign up so that their currently viewing shows will be publicly viewable.
1. **January 7, 2023** — New page for individual episodes
1. **January 7, 2023** — People can mark individual episodes as seen
1. **January 7, 2023** — start recording episode details in database
1. **December 24, 2022** — add following and followers page to profiles
1. **December 24, 2022** — add simple admin page with some basic stats
1. **December 24, 2022** — add [changelog page](/changelog) and [roadmap page](/roadmap)
1. **December 24, 2022** — limit the reviews page to your own reviews, and reviews from people you follow
1. **December 24, 2022** — limit [an individual's reviews page](/maxjacobson/reviews) to 10 recent reviews
1. **December 24, 2022** — limit the reviews page to 10 recent reviews
1. **December 24, 2022** — limit the reviews page to authenticated guests
1. **December 19, 2022** — Order shows on homepage by title and status, not just status
1. **June 18, 2022** — Magic links are now more flexibile, and will work even if you type your email with mixed case or trailing spaces
1. **June 18, 2022** — People can delete their reviews
1. **June 18, 2022** — When filtering homepage, save the filters in the URL so they can be sticky
1. **June 18, 2022** — Show the note to self on the homepage
1. **May 22, 2022** — Make it possible to import two shows with the same name, for remakes etc
1. **April 4, 2022** — Improve experience when importing shows
1. **November 5, 2021** — Improve show import flow by doing a search and letting you pick the one you actually definitely want
1. **October 24, 2021** — Add new "next up" show status, and automatically move shows into that status when a new season is available
1. **October 10, 2021** — Redesign to stop using [Shopify's Polaris design system](https://polaris.shopify.com/) but, rather, just use a really small handful of lines of CSS
1. **May 1, 2021** — Display season-specific posters
1. **April 26, 2021** — People can set their default review visibility for new reviews
1. **April 25, 2021** — People can tick off which seasons of shows that they've seen from the show page
1. **April 25, 2021** — Link to profile page from review page
1. **April 11, 2021** — [first review](/maxjacobson/shows/the-man-in-the-high-castle/season-1) is posted
1. **April 11, 2021** — Show global feed of reviews on reviews page
1. **April 10, 2021** — People can write reviews of seasons of shows, with star ratings, text, and visibility
1. **April 10, 2021** — People can follow each other
1. **April 10, 2021** — People can choose whether or not to show their currently watching shows on their profile page
1. **April 10, 2021** — People can filter the homepage by show status
1. **April 5, 2021** — People can tick off which seasons of shows that they've seen
1. **April 4, 2021** — People can indicate the status of their relationship to a show (currently watching, waiting for more, etc)
1. **April 4, 2021** — Display show posters
1. **March 28, 2021** — Added a navbar
1. **March 27, 2021** — Switch from Wikipedia to TMDB as the source of data
1. **March 21, 2021** — People can search for shows
1. **March 14, 2021** — People can add "note to self" about a show
1. **March 13, 2021** — People can add shows they're interested in
1. **March 9, 2021** — Development starts
