# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Show Roadmap Sections to work so I can use Portfolio.

  @EALC79500 @EAIV74001
  Scenario: Show Roadmap Sections capability executes
    Given the Portfolio eApp is open
    When capability EALC79500 (Show Roadmap Sections) is invoked
    Then EAIV74001 (Roadmap View) is not empty
