# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Work In Company From Spaces to work so I can use Portfolio.

  @EALC28902 @EAIV28920
  Scenario: Work In Company From Spaces capability executes
    Given the Portfolio eApp is open
    When capability EALC28902 (Work In Company From Spaces) is invoked
    Then EAIV28920 (Company Work In Answer) is not empty
