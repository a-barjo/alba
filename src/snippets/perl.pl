my $text = "hello world 42 times";
my ($word, $num) = $text =~ /^(\w+)\s+\w+\s+(\d+)/;
my @nums = map { $_ * 2 } (1, 2, 3);

print "Word: $word, Num: $num\n";
local $_ = join ", ", @nums;
print "Doubled: $_\n";
