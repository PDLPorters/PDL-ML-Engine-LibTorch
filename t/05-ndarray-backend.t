use strict;
use warnings;
use Test::More;
use PDL::LiteF;
use PDL::ML::NDArray::Backend::LibTorch;

my $a = PDL::ML::NDArray::Backend::LibTorch->from_pdl(pdl(float, [1, 2, 3]));
my $b = PDL::ML::NDArray::Backend::LibTorch->from_pdl(pdl(float, [4, 5, 6]));

my $sum = PDL::ML::NDArray::Backend::LibTorch->add($a, $b);
my $p   = PDL::ML::NDArray::Backend::LibTorch->to_pdl($sum);
is_deeply($p->unpdl, [5, 7, 9], 'add + to_pdl roundtrip');

my $prod = PDL::ML::NDArray::Backend::LibTorch->mul($a, $b);
is_deeply(PDL::ML::NDArray::Backend::LibTorch->to_pdl($prod)->unpdl, [4, 10, 18], 'mul + to_pdl roundtrip');

done_testing;
