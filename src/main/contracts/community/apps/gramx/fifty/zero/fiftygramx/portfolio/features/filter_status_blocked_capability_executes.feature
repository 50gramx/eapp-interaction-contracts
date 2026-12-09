# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Filter status blocked to work so I can use Portfolio.

  @EALC27592 @EAIV27513
  Scenario: Filter status blocked capability executes
    Given the Portfolio eApp is open
    When capability EALC27592 (Filter status blocked) is invoked
    Then EAIV27513 (Search query) is not empty
