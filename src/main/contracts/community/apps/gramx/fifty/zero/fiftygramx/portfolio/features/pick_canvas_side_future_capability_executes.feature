# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas side future to work so I can use Portfolio.

  @EALC27157 @EAIV27147
  Scenario: Pick canvas side future capability executes
    Given the Portfolio eApp is open
    When capability EALC27157 (Pick canvas side future) is invoked
    Then EAIV27147 (Canvas Side) is not empty
