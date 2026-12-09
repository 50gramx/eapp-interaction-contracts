# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Share Page Share, Cost Off to work so I can use Portfolio.

  @EALC27603 @EAIV27502 @EAIV27503 @EAIV27521 @EAIV27549 @EAIV27050.uid @EAIV27580
  Scenario: Share Page Share, Cost Off capability executes
    Given EAIV27502 (Share Page Scope) is set to "test-value"
    And EAIV27503 (Share Page Target) is set to "test-value"
    And EAIV27521 (Share Page Audience) is set to "test-value"
    And EAIV27549 (Share Page Expires) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27603 (Share Page Share, Cost Off) is invoked
    Then EAIV27580 (Share Page Answer) is not empty
