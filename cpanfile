on 'configure' => sub {
    requires 'Alien::LibTorch'    => '0.003';
    requires 'ExtUtils::CppGuess' => '0.26';
    requires 'PDL'                => '2.093';
};

requires 'Carp'         => '0';
requires 'PDL'          => '2.093';
requires 'PDL::ML'      => '0';

on 'test' => sub {
    requires 'Test::More' => '0.88';
};
