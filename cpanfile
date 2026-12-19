requires 'perl', '5.024';

requires 'Test::Deep';
requires 'Scope::Guard';
requires 'Module::Spy', '0.03';
requires 'Term::Encoding';
requires 'Module::Load';
requires 'Try::Tiny';
requires 'Moo';

recommends 'Devel::CodeObserver', '0.11';

on 'test' => sub {
    requires 'Test::More', '0.98';
    requires 'Test::Requires';
    requires 'Test::Base::Less';
    requires 'Text::Diff';
};

on 'configure' => sub {
    requires 'Module::Build::Tiny', '0.035';
};

on 'develop' => sub {
    # Optional modules used by t/04_log_minimal.t
    requires 'Log::Minimal';
    requires 'Test::MockTime';
};

