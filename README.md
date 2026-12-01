# Chess Tracker

PROG31975 – Advanced Mobile App Development
Group 9 · Illia Tkach ·

Chess Tracker is an iOS app for players who play rapid on chess.com. It downloads the player's recent rapid games, groups them by opening and shows how well the player scores with each one, so they can see which openings need work. The app also keeps study notes in the cloud, finds chess clubs near the player and shows their rating on a home-screen widget.

## Features

| Feature | Description |
|---|---|
| Retrieving information from an API | Links a chess.com username and imports the newest 3 months of rapid games from the chess.com Published-Data API. Games are cached on the device with SwiftData. Pull to refresh downloads new games without creating duplicates. |
| Searching and filtering information | Score and win/draw/loss record for every opening, a colour filter (Both / White / Black), search by opening name, and summary cards with the rapid rating and overall score. |
| Tracking progress | Opening Detail lists every game played with an opening, with the result, opponent, rating and date. |
| Creating and managing records | Study notes (title, opening, notes) stored in Cloud Firestore. Notes can be added and deleted, and the list updates live. |
| Location-based information | Gets the device location, shows the current city with reverse geocoding and lists chess clubs within 10 km on a map and in a list sorted by distance. |
| WidgetKit | A small home-screen widget showing the rapid rating and overall score, updated after every import and refresh. |

### How the opening score works

- **Score %** = (wins + 0.5 × draws) ÷ games × 100
- Openings are grouped by family, taken from the opening link chess.com attaches to each game (for example "Sicilian Defense").
- An opening with fewer than 5 games is shown faded with a "few games" label, so one or two results don't make it look strong or weak.

## Screens

| Screen | Purpose |
|---|---|
| Onboarding | Enter a chess.com username, find the player and import games with a progress bar. Shown only until an account is linked. |
| Openings | Summary cards, colour filter, search and the list of openings with score, results and a win/draw/loss bar. Menu: Switch user. |
| Opening Detail | Score, number of games and the list of games for one opening. |
| Study | Study notes from Firestore. **+** adds a note; swipe left to delete. |
| Clubs | Current city, a map with a marker for each club and a list of clubs sorted by distance. |
| Widget | Rapid rating and overall score on the home screen. |

## Screenshots

TBD

## Architecture

The app uses MVVM.

| Layer | Files | Responsibility |
|---|---|---|
| Models | `Game`, `GameEnums`, `ChessComDTOs`, `GameFilter`, `OpeningStats`, `SummaryStats`, `StudyNote`, `ChessClub` | Data types. `Game` is a SwiftData model; the DTOs decode chess.com's JSON and convert it to `Game`. |
| Services | `ChessComService`, `GameSyncService`, `OpeningStatsCalculator`, `AuthService`, `StudyNoteRepository`, `LocationManager`, `ClubSearchService` | Networking, import and refresh, statistics, Firebase sign-in, Firestore access, location and MapKit search. |
| ViewModels | `OnboardingViewModel`, `OpeningsViewModel`, `OpeningDetailViewModel`, `StudyNotesViewModel`, `ClubsViewModel` | State and logic for each screen. |
| Views | Onboarding, Openings, Opening Detail, Study, Clubs | SwiftUI screens. |
| Widget | `ChessTrackerWidget`, `WidgetData` | Home-screen widget and the data it shares with the app through an App Group. |


## Data from chess.com
 
The app uses two endpoints of the public chess.com Published-Data API. The examples are shortened to the fields the app reads; chess.com sends many more.
 
**1. Monthly archives:** `GET https://api.chess.com/pub/player/{username}/games/archives`
 
Used to check that the player exists and to find the newest 3 months.
 
```json
{
  "archives": [
    "https://api.chess.com/pub/player/illia/games/2026/09",
    "https://api.chess.com/pub/player/illia/games/2026/10",
    "https://api.chess.com/pub/player/illia/games/2026/11"
  ]
}
```
 
**2. Games in one month:** `GET` on one of the archive URLs above
 
```json
{
  "games": [
    {
      "url": "https://www.chess.com/game/live/123456789",
      "end_time": 1763600000,
      "rated": true,
      "time_class": "rapid",
      "rules": "chess",
      "eco": "https://www.chess.com/openings/Italian-Game-Two-Knights-Defense",
      "white": { "username": "Illia", "rating": 446, "result": "win" },
      "black": { "username": "opponent123", "rating": 431, "result": "resigned" }
    }
  ]
}
```
 
How each game is converted into a saved `Game`:
 
| JSON field | Saved as |
|---|---|
| `url` | Unique ID, so refreshing updates a game instead of duplicating it |
| `end_time` | End date (seconds since 1970 → `Date`) |
| `time_class`, `rules` | Only `"rapid"` games with `"chess"` rules are kept |
| `white` / `black` | The user's colour, result, rating, and the opponent's name and rating |
| `result` | `"win"` on the user's side → win; `"win"` on the opponent's side → loss; neither side won → draw |
| `eco` | Opening family: the first two words of the link's last part, e.g. "Italian Game" |



## Technologies

- Swift 6, SwiftUI, Xcode 26
- SwiftData (game cache)
- Firebase Authentication (anonymous sign-in) and Cloud Firestore (study notes)
- Core Location (`CLLocationManager`) and MapKit (`MKReverseGeocodingRequest`, `MKLocalSearch`, `Map`)
- WidgetKit with an App Group
- chess.com Published-Data API (no key required)

## Branches

- `master`: merged, working versions at the end of each phase
- `illia-dev`: day-to-day development
