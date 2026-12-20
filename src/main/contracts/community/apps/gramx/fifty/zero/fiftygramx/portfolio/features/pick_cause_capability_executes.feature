# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Cause to work so I can use Portfolio.

  @EALC27658 @EAIV27652
  Scenario: Pick Cause capability executes
    Given the Portfolio eApp is open
    When capability EALC27658 (Pick Cause) is invoked
    Then EAIV27652 (Picked Cause) is not empty
