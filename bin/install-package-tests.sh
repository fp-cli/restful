#!/usr/bin/env bash

set -ex

PACKAGE_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )"/../ && pwd )"

download() {
    if [ `which curl` ]; then
        curl -s "$1" > "$2";
    elif [ `which wget` ]; then
        wget -nv -O "$2" "$1"
    fi
}

install_fp_cli() {

	# the Behat test suite will pick up the executable found in $FP_CLI_BIN_DIR
	mkdir -p $FP_CLI_BIN_DIR
	download https://raw.githubusercontent.com/fp-cli/builds/gh-pages/phar/fp-cli-nightly.phar $FP_CLI_BIN_DIR/fp
	chmod +x $FP_CLI_BIN_DIR/fp

}

download_behat() {

	cd $PACKAGE_DIR
	download https://getcomposer.org/installer installer
	php installer
	php composer.phar require --dev behat/behat='~2.5'

}

install_db() {
	mysql -e 'CREATE DATABASE IF NOT EXISTS fp_cli_test;' -uroot
	mysql -e 'GRANT ALL PRIVILEGES ON fp_cli_test.* TO "fp_cli_test"@"localhost" IDENTIFIED BY "password1"' -uroot
}

install_fp_cli
download_behat
install_db
