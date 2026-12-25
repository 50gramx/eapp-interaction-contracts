# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change A Product Section to work so I can use Portfolio.

  @EALC73279 @EAIV27240 @EAIV73257 @EAIV27241 @EAIV27242 @EAIV27243
  Scenario: Change A Product Section capability executes
    Given the Portfolio eApp is open
    When capability EALC73279 (Change A Product Section) is invoked
    Then EAIV27240 (Product Vision Section Key) is not empty
    Then EAIV73257 (Section Being Changed) is not empty
    Then EAIV27241 (Product Vision Words) is not empty
    Then EAIV27242 (Product Vision Owner) is not empty
    Then EAIV27243 (Product Vision Label) is not empty
