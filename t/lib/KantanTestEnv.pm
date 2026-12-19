package KantanTestEnv;
use strict;
use warnings;

# Loaded into the child processes spawned by t::Util::run_test so that the
# output doesn't depend on the locale of the machine running the tests.
# Test::Kantan picks the terminal encoding (and whether to use the UTF-8
# icons) from Term::Encoding, which returns e.g. "ansi_x3.4-1968" when
# LANG is unset or "C". The expected outputs were recorded on UTF-8.
require Term::Encoding;
{
    no warnings 'redefine';
    *Term::Encoding::get_encoding = sub { 'utf-8' };
}

1;
