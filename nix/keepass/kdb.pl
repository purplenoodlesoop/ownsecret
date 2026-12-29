# Write the two databases File::KeePass can write that KeePassXC cannot: the
# KeePass 1 `.kdb` older KeePassX wrote, and a KDBX 3.1, which is the shape
# KeePassX 2 wrote. Both hold the entries the KDBX 4 sample holds but for the
# one in its recycle bin, which KeePass 1 has no notion of, so that what an
# import makes of the three shapes can be compared.
use strict;
use warnings;
use File::KeePass;

my ($kdb, $legacy) = @ARGV;
my $password = "open sesame";

sub built {
    my ($version) = @_;
    my $keepass = File::KeePass->new;
    $keepass->{header} = { version => $version };
    my $general = $keepass->add_group({ title => 'General', id => 1 });
    my $work = $keepass->add_group({ title => 'Work', group => $general, id => 2 });
    $keepass->add_entry({
        group    => $general,
        id       => 'kdb-entry-mail01',
        title    => 'Mail',
        username => 'ann',
        password => 's3cret',
        url      => 'https://mail.example.org',
        comment  => "First line\nSecond line",
        binary   => { 'note.txt' => 'hello' },
    });
    $keepass->add_entry({ group => $general, id => 'kdb-entry-bare02', title => 'Bare' });
    $keepass->add_entry({
        group    => $general,
        id       => 'kdb-entry-xprd03',
        title    => 'Expired',
        username => 'gone',
        expires  => '2020-01-01 00:00:00',
        expires_enabled => 1,
    });
    # What KeePass 1 had nowhere else to keep the database's own settings:
    # a record shaped like an entry, marked as one of these, which KeePass
    # itself never shows. KDBX keeps its settings elsewhere and never wrote
    # one, so only the older shape carries it.
    $keepass->add_entry({
        group    => $general,
        id       => 'kdb-meta-stream1',
        title    => 'Meta-Info',
        username => 'SYSTEM',
        url      => '$',
        binary   => { 'bin-stream' => "\x01\x00\x00\x00" },
    }) if $version == 1;
    $keepass->add_entry({
        group    => $work,
        id       => 'kdb-entry-pyrl04',
        title    => 'Payroll',
        username => 'ann@work',
        password => 'w0rk',
    });
    return $keepass;
}

built(1)->save_db($kdb, $password);
built(2)->save_db($legacy, $password);

for my $file ($kdb, $legacy) {
    my $read = File::KeePass->new->load_db($file, $password);
    print "$file: keepass ", ($read->{header}{version} // '?'), "\n";
    print "  [", $_->{id}, "] ", ($_->{title} // ''), "\n" for $read->find_entries({});
}
