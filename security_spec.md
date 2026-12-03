# Chainpress Firestore Security Specification

## 1. Data Invariants
1. A `UserStats` document at `/users/{userId}` can only be read, created, or updated by the verified authenticated user whose `request.auth.uid == userId`.
2. A `PuzzleRecord` document at `/users/{userId}/puzzles/{puzzleKey}` can only exist when `/users/{userId}` exists (or is created in the same atomic batch), and `uid` inside the payload must strictly match `request.auth.uid`.
3. Once a `PuzzleRecord` reaches a terminal status (`won` or `forfeited`), it is permanently locked against further updates.
4. Immutable fields (`uid`, `createdAt`, `puzzleKey`, `mode`, `dateStr`, `parSteps`) cannot change after creation.
5. All timestamps (`createdAt`, `updatedAt`) must equal `request.time`.

## 2. Dirty Dozen Adversarial Payloads (Expected: PERMISSION_DENIED)
1. Unauthenticated read of `/users/userA`.
2. Authenticated `userB` attempting `get` on `/users/userA`.
3. Authenticated `userA` attempting `list` on `/users` (collection-wide user scraping).
4. Authenticated `userA` creating `/users/userA` with `uid: "userB"` (identity spoofing).
5. Authenticated `userA` creating `/users/userA` with an extra shadow field `isAdmin: true`.
6. Authenticated `userA` creating `/users/userA` with a client-forged `createdAt` timestamp not equal to `request.time`.
7. Authenticated `userA` updating `/users/userA` to mutate `createdAt` or `uid`.
8. Authenticated `userA` creating `/users/userA/puzzles/daily-2026-12-02` with oversized `shareGrid` (> 400 chars) or oversized `rungs` (> 12 items).
9. Authenticated `userA` creating `/users/userA/puzzles/bad$id` with invalid characters in `puzzleKey` (ID poisoning).
10. Authenticated `userA` updating a `PuzzleRecord` whose `status` is already `won` back to `in_progress`.
11. Authenticated `userA` updating a `PuzzleRecord` to change `parSteps` or `mode`.
12. Authenticated `userB` querying `/users/userA/puzzles` via `list`.
