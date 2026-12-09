# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Share Scope Release to work so I can use Portfolio.

  @EALC27601 @EAIV27502
  Scenario: Share Scope Release capability executes
    Given the Portfolio eApp is open
    When capability EALC27601 (Share Scope Release) is invoked
    Then EAIV27502 (Share Page Scope) is not empty
