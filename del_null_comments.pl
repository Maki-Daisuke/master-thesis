while ( @ARGV ) {
    my $file = shift;
    open FILE, $file  or die $!;
    local $/ = undef;
    (my $text = <FILE>) =~ s/%\n//g;
    close FILE;
    open FILE, "> $file"  or die $!;
    print FILE $text;
    close FILE;
}
