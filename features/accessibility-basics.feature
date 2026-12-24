Feature: Accessibility basics
  As a visitor using assistive technology
  I want public pages to follow basic accessibility practices
  So that I can understand and use the content

  Background:
    Given I open a public page

  Scenario: Page has a clear heading structure
    Then the page should have exactly one main heading
    And headings should appear in a logical order

  Scenario: Images have text alternatives
    When I inspect the images on the page
    Then each informative image should have descriptive alt text
    And decorative images should have empty alt text

  Scenario: Interactive elements are keyboard accessible
    When I navigate the page using only the keyboard
    Then I should be able to reach every link and button
    And the focused element should be clearly visible

  Scenario: Form fields have labels
    Given the page contains a form
    Then every input should have an associated label
    And required fields should be identified in text
