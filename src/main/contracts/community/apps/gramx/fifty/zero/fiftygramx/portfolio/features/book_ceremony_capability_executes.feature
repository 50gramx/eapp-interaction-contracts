# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Book Ceremony to work so I can use Portfolio.

  @EALC27635 @EAIV27050.uid @EAIV27616 @EAIV27617 @EAIV27618 @EAIV27619 @EAIV73205
  Scenario: Book Ceremony capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27616 (Ceremony Kind) is set to "test-value"
    And EAIV27617 (Ceremony Title) is set to "test-value"
    And EAIV27618 (Ceremony When) is set to "test-value"
    And EAIV27619 (Ceremony Attendees) is set to "test-value"
    When capability EALC27635 (Book Ceremony) is invoked
    Then EAIV73205 (Ceremony Write Answer) is not empty
