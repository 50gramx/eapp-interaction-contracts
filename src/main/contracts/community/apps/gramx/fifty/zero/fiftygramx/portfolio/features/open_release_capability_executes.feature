# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Release to work so I can use Portfolio.

  @EALC27102 @EAIV27094
  Scenario: Open Release capability executes
    Given the Portfolio eApp is open
    When capability EALC27102 (Open Release) is invoked
    Then EAIV27094 (Release Id) is not empty
