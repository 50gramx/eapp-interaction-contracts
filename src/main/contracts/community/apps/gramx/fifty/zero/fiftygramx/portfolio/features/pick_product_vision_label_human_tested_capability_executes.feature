# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Product Vision label Human tested to work so I can use Portfolio.

  @EALC27274 @EAIV27243
  Scenario: Pick Product Vision label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27274 (Pick Product Vision label Human tested) is invoked
    Then EAIV27243 (Product Vision Label) is not empty
