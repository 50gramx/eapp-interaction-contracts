# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Draft to work so I can use Portfolio.

  @EALC27672 @EAIV27010
  Scenario: Pick Draft capability executes
    Given the Portfolio eApp is open
    When capability EALC27672 (Pick Draft) is invoked
    Then EAIV27010 (Current Item) is not empty
