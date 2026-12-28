# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Reports For One Increment to work so I can use Portfolio.

  @EALC76013 @EAIV76016 @EAIV76017
  Scenario: Reports For One Increment capability executes
    Given the Portfolio eApp is open
    When capability EALC76013 (Reports For One Increment) is invoked
    Then EAIV76016 (Reports Increment) is not empty
    Then EAIV76017 (Reports Increment Words) is not empty
