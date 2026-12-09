# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick action carry to work so I can use Portfolio.

  @EALC27166 @EAIV27162
  Scenario: Pick action carry capability executes
    Given the Portfolio eApp is open
    When capability EALC27166 (Pick action carry) is invoked
    Then EAIV27162 (Key Result Action) is not empty
