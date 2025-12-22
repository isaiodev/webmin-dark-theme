
sub theme_header {
    my ($title, $image, $help, $config, $module_help, $right, $left, $context, $bodyattr) = @_;

    print "<!DOCTYPE html>\n";
    print "<html>\n";
    print "<head>\n";
    print "<title>", $title || "Login", "</title>\n";
    print "<meta charset='utf-8'>\n";
    print "<meta name='viewport' content='width=device-width, initial-scale=1'>\n";
    print "<link rel='stylesheet' href='/unauthenticated/style.css'>\n";
    print "<script src='/unauthenticated/theme.js'></script>\n";
    print "</head>\n";

    my $is_login = !defined($title);
    my $body_class = "dark-mode";
    if ($is_login) {
        $body_class .= " session_login";
    }

    print "<body class='$body_class' $bodyattr>\n";

    if (!$is_login) {
        # Normal page
        print "<header class='top-bar'>\n";
        print "  <a href='/' class='logo'>Dashdark X</a>\n";
        print "  <div class='actions'>\n";
        print "    <button id='theme-toggle' title='Toggle Theme'>Theme</button>\n";
        print "  </div>\n";
        print "</header>\n";

        print "<div class='layout-wrapper'>\n";

        # Sidebar
        print "<nav class='sidebar'>\n";
        print "<ul>\n";

        # Fetch modules
        my @modules = &get_available_module_infos();
        my %cats;
        foreach my $m (@modules) {
             $cats{$m->{'category'}} ||= [];
             push(@{$cats{$m->{'category'}}}, $m);
        }

        # Sort and Render Categories
        # Standard Webmin categories order or alphabetical? Alphabetical keys is easiest.
        foreach my $c (sort keys %cats) {
            # Skip empty categories if any
            next unless @{$cats{$c}};

            my $cat_name = $c || "Others";
            print "<li class='category-header'>$cat_name</li>\n";

            foreach my $m (sort { $a->{'desc'} cmp $b->{'desc'} } @{$cats{$c}}) {
                print "<li><a href='/$m->{'dir'}/'>$m->{'desc'}</a></li>\n";
            }
        }
        print "</ul>\n";
        print "</nav>\n"; # End Sidebar

        print "<main class='main-content'>\n";

        print "<div class='page-header'>\n";
        if ($image) {
             print "<img src='$image' class='page-icon' alt=''> ";
        }
        print "<h1>$title</h1>\n";
        print "</div>\n";

        if ($left || $right) {
            print "<div class='module-actions'>\n";
            print "  <div class='action-left'>$left</div>\n" if $left;
            print "  <div class='action-right'>$right</div>\n" if $right;
            print "</div>\n";
        }
        # Content follows...
    } else {
        # Login page
        print "<div class='login-container'>\n";
        print "<div class='login-header'><h1>Dashdark X</h1><p>Welcome back</p></div>\n";
        # The form comes after this
    }
}

sub theme_footer {
    my ($title) = @_;
    if (defined($title)) {
        print "</main>\n"; # Close main-content
        print "</div>\n"; # Close layout-wrapper
    } else {
        # Login footer
        print "</div>\n"; # Close login-container
    }
    print "</body>\n";
    print "</html>\n";
}

1;
