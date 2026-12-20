# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Accept Portfolio Terms Personal to work so I can use Portfolio.

  @EALC27741 @EAIV27696 @EAIV27721
  Scenario: Accept Portfolio Terms Personal capability executes
    Given EAIV27696 (New Company Id) is set to "test-value"
    When capability EALC27741 (Accept Portfolio Terms Personal) is invoked
    Then EAIV27721 (Install Answer) is not empty
