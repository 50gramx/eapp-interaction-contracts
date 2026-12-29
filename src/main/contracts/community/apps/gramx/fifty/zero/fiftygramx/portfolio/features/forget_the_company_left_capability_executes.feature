# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Forget The Company Left to work so I can use Portfolio.

  @EALC76330 @EAIV76017
  Scenario: Forget The Company Left capability executes
    Given the Portfolio eApp is open
    When capability EALC76330 (Forget The Company Left) is invoked
    Then EAIV76017 (Reports Increment Words) is not empty
