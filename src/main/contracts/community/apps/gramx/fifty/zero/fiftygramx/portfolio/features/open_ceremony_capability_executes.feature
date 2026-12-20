# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Ceremony to work so I can use Portfolio.

  @EALC27637 @EAIV27010
  Scenario: Open Ceremony capability executes
    Given the Portfolio eApp is open
    When capability EALC27637 (Open Ceremony) is invoked
    Then EAIV27010 (Current Item) is not empty
