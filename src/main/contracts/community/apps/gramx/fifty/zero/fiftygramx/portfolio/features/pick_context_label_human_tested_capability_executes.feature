# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context label Human tested to work so I can use Portfolio.

  @EALC27244 @EAIV27211
  Scenario: Pick context label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27244 (Pick context label Human tested) is invoked
    Then EAIV27211 (Solution Context Label) is not empty
