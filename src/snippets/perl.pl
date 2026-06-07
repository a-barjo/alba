#!/usr/bin/perl
use strict;
use warnings;

# count lines
my $count = 0;

while (my $line = <STDIN>) {
  chomp $line;
  next if $line =~ /^\s*$/;
  $count++;
}

print "$count non-empty lines\n";
