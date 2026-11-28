# @author SATO Kentaro
# @license BSD-2-Clause

use v5.30;
use warnings FATAL => qw(numeric syntax uninitialized);
use utf8;
use Getopt::Long 2.33 ();

exit 2 if (!Getopt::Long::Parser->new(config => [qw(bundling no_getopt_compat)])->getoptions(
	\my %opt,
	'T|type-id=s',
));

exit if ($opt{T} && $opt{T} !~ /^8\.0-/);

my $path = $ARGV[0] // die;
my $data = do {
	$/ = undef;
	open(my $fh, '<', -e "$path~" ? "$path~" : $path) or die $!;
	scalar <$fh>;
};

$data = replace($data,
	'function find_config_w32(dirname)',
	'MODULES.Add(n, item);',
	sub {
		my ($target) = @_;
		$target =~ s{\bvar c, i, ok, n;\K}{n = '';};
		$target;
	},
);

rename($path, "$path~");
open(my $fh, '>', $path) or die $!;
print $fh $data;
close($fh);
exit;

sub replace {
	my ($data, $fromStr, $toStr, $patch) = @_;
	my $from = index($data, $fromStr);
	die "no from match: $fromStr" if ($from == -1);
	my $to = index($data, $toStr, $from);
	die "no to match: $toStr" if ($to == -1);
	$to += length $toStr;
	if (ref $patch) {
		$patch = $patch->(substr($data, $from, $to - $from));
	}
	substr($data, $from, $to - $from) = $patch;
	return $data;
}
