# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Post Comment to work so I can use Portfolio.

  @EALC27111 @EAIV27010 @EAIV27050.uid @EAIV27109 @EAIV27110 @EAIV27109 @EAIV27124
  Scenario: Post Comment capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27109 (Comment Draft) is set to "test-value"
    When capability EALC27111 (Post Comment) is invoked
    Then EAIV27110 (Comment Thread) is not empty
    Then EAIV27109 (Comment Draft) is not empty
    Then EAIV27124 (Comment Next Page) is not empty
