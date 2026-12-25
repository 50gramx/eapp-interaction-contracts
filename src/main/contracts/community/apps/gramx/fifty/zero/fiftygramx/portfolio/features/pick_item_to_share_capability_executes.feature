# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Item To Share to work so I can use Portfolio.

  @EALC73259 @EAIV27503
  Scenario: Pick Item To Share capability executes
    Given the Portfolio eApp is open
    When capability EALC73259 (Pick Item To Share) is invoked
    Then EAIV27503 (Share Page Target) is not empty
