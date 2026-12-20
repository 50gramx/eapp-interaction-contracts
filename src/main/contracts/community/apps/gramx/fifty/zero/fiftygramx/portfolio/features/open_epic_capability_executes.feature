# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Epic to work so I can use Portfolio.

  @EALC27092 @EAIV27078
  Scenario: Open Epic capability executes
    Given the Portfolio eApp is open
    When capability EALC27092 (Open Epic) is invoked
    Then EAIV27078 (Epic Id) is not empty
