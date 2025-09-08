<?php
/**
 * Use FP-API at the command line.
 */

require_once __DIR__ . '/inc/RestCommand.php';
require_once __DIR__ . '/inc/Runner.php';

if ( class_exists( 'FP_CLI' ) ) {
	\FP_REST_CLI\Runner::load_remote_commands();
	FP_CLI::add_hook( 'after_fp_load', '\FP_REST_CLI\Runner::after_fp_load' );
}
