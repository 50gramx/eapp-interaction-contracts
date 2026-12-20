# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis section Smallest test (MVP) to work so I can use Portfolio.

  @EALC27416 @EAIV27373
  Scenario: Pick Lean UX hypothesis section Smallest test (MVP) capability executes
    Given the Portfolio eApp is open
    When capability EALC27416 (Pick Lean UX hypothesis section Smallest test (MVP)) is invoked
    Then EAIV27373 (Lean UX hypothesis Section Key) is not empty
