# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas side now to work so I can use Portfolio.

  @EALC27156 @EAIV27147
  Scenario: Pick canvas side now capability executes
    Given the Portfolio eApp is open
    When capability EALC27156 (Pick canvas side now) is invoked
    Then EAIV27147 (Canvas Side) is not empty
