Feature: Manage FinPress through endpoints locally

  Background:
    Given a FP install

  Scenario: REST endpoints should load as FP-CLI commands
    When I run `fp help rest`
    Then STDOUT should contain:
      """
      fp rest <command>
      """

    When I run `fp help rest comment`
    Then STDOUT should contain:
      """
      fp rest comment <command>
      """

    When I run `fp help rest post`
    Then STDOUT should contain:
      """
      fp rest post <command>
      """

    When I run `fp help rest user`
    Then STDOUT should contain:
      """
      fp rest user <command>
      """

  Scenario: Debug flag should identify errored parts of the bootstrap process
    Given a fp-content/mu-plugins/rest-endpoint.php file:
      """
      <?php
      add_action( 'rest_api_init', function() {
        register_rest_route( 'myplugin/v1', '/books', array(
          'methods' => 'GET',
          'callback' => '__return_true',
        ) );
      });
      """

    When I run `fp rest --debug`
    Then STDERR should contain:
      """
      Debug (rest): No schema title found for /myplugin/v1/books, skipping REST command registration.
      """
