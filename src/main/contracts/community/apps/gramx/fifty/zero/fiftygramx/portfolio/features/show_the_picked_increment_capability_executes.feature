# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Show The Picked Increment to work so I can use Portfolio.

  @EALC76011 @EAIV76013
  Scenario: Show The Picked Increment capability executes
    Given the Portfolio eApp is open
    When capability EALC76011 (Show The Picked Increment) is invoked
    Then EAIV76013 (Increment Shown) is not empty
