# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Share Scope Sprint to work so I can use Portfolio.

  @EALC27602 @EAIV27502
  Scenario: Share Scope Sprint capability executes
    Given the Portfolio eApp is open
    When capability EALC27602 (Share Scope Sprint) is invoked
    Then EAIV27502 (Share Page Scope) is not empty
