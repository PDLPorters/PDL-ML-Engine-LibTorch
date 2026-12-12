package PDL::ML::NDArray::Backend::LibTorch;

use 5.016;
use strict;
use warnings;
use Carp qw(croak);
use PDL::LiteF;

our $VERSION = '0.001';

sub available {
    return eval { require PDL::ML::Engine::LibTorch; 1 } ? 1 : 0;
}

sub device {
    my ($class, $dev) = @_;
    return $dev // 'cpu';
}

sub from_pdl {
    my ($class, $pdl, %opts) = @_;
    croak 'from_pdl requires a PDL ndarray'
        unless ref($pdl) && eval { $pdl->isa('PDL') };
    my $device = $class->device($opts{device});
    if ($class->available && PDL::ML::Engine::LibTorch->can('tensor_from_pdl')) {
        return PDL::ML::Engine::LibTorch::tensor_from_pdl($pdl, $device);
    }
    return bless {
        pdl    => $pdl->copy,
        device => $device,
    }, $class;
}

sub to_pdl {
    my ($class, $handle) = @_;
    return $handle if ref($handle) && eval { $handle->isa('PDL') };
    if (ref($handle) && $handle->can('to_pdl') && !eval { $handle->isa($class) }) {
        return $handle->to_pdl;
    }
    return $handle->{pdl}->copy if ref($handle) eq $class && defined $handle->{pdl};
    croak 'to_pdl requires a LibTorch tensor handle or PDL ndarray';
}

sub add    { my ($c, $a, $b) = @_; $c->from_pdl($c->to_pdl($a) + $c->to_pdl($b)) }
sub sub    { my ($c, $a, $b) = @_; $c->from_pdl($c->to_pdl($a) - $c->to_pdl($b)) }
sub mul    { my ($c, $a, $b) = @_; $c->from_pdl($c->to_pdl($a) * $c->to_pdl($b)) }
sub matmul { my ($c, $a, $b) = @_; $c->from_pdl($c->to_pdl($a) x $c->to_pdl($b)) }

1;

__END__

=head1 NAME

PDL::ML::NDArray::Backend::LibTorch - LibTorch backend driver for PDL::ML::NDArray

=head1 DESCRIPTION

Provides the C<libtorch> PGS-style backend driver for L<PDL::ML::NDArray>,
living alongside L<PDL::ML::Engine::LibTorch> so L<PDL::ML::NDArray> can
discover it via C<require> without hard dependencies.

=cut
