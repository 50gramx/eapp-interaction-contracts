# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Product Vision Positioning to work so I can use Portfolio.

  @EALC27279 @EAIV27239 @EAIV27245 @EAIV27246 @EAIV27247 @EAIV27248 @EAIV27249 @EAIV27250 @EAIV27251 @EAIV27050.uid @EAIV27244 @EAIV27238
  Scenario: Save Product Vision Positioning capability executes
    Given EAIV27239 (Product Vision Id) is set to "test-value"
    And EAIV27245 (Product Vision Positioning For) is set to "test-value"
    And EAIV27246 (Product Vision Positioning who) is set to "test-value"
    And EAIV27247 (Product Vision Positioning our product is) is set to "test-value"
    And EAIV27248 (Product Vision Positioning that) is set to "test-value"
    And EAIV27249 (Product Vision Positioning unlike) is set to "test-value"
    And EAIV27250 (Product Vision Positioning we) is set to "test-value"
    And EAIV27251 (Product Vision Positioning Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27244 (Product Vision Revision) is set to "test-value"
    When capability EALC27279 (Save Product Vision Positioning) is invoked
    Then EAIV27238 (Product Vision Saved) is not empty
