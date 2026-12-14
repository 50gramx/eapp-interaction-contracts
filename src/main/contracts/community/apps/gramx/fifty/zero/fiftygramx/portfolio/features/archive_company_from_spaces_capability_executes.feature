# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Archive Company From Spaces to work so I can use Portfolio.

  @EALC28905 @EAIV28931
  Scenario: Archive Company From Spaces capability executes
    Given the Portfolio eApp is open
    When capability EALC28905 (Archive Company From Spaces) is invoked
    Then EAIV28931 (Archive Company Answer) is not empty
