# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Archive Company From Spaces Inline to work so I can use Portfolio.

  @EALC72006 @EAIV28931
  Scenario: Archive Company From Spaces Inline capability executes
    Given the Portfolio eApp is open
    When capability EALC72006 (Archive Company From Spaces Inline) is invoked
    Then EAIV28931 (Archive Company Answer) is not empty
