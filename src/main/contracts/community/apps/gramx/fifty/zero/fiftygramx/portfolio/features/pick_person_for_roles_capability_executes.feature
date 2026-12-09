# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick person for roles to work so I can use Portfolio.

  @EALC27557 @EAIV27536
  Scenario: Pick person for roles capability executes
    Given the Portfolio eApp is open
    When capability EALC27557 (Pick person for roles) is invoked
    Then EAIV27536 (Roles Person Text) is not empty
