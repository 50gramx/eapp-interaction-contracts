# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Show Roadmap By Theme to work so I can use Portfolio.

  @EALC74003 @EAIV74001
  Scenario: Show Roadmap By Theme capability executes
    Given the Portfolio eApp is open
    When capability EALC74003 (Show Roadmap By Theme) is invoked
    Then EAIV74001 (Roadmap View) is not empty
