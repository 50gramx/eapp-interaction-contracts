# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Discussions: agent proposals to work so I can use Portfolio.

  @EALC27578 @EAIV31008
  Scenario: Discussions: agent proposals capability executes
    Given the Portfolio eApp is open
    When capability EALC27578 (Discussions: agent proposals) is invoked
    Then EAIV31008 (Discussions Filter) is not empty
