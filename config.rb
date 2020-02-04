# always include this:
Gollum::Page.send :remove_const, :FORMAT_NAMES if defined? Gollum::Page::FORMAT_NAMES

# first remove all markups:
Gollum::Markup.formats.clear

# and then define the sole markup to be supported:
Gollum::Markup.formats[:md] = {
  :name => "Markdown",
  :regexp => /md/,
  :reverse_links => true
}

Gollum::Markup.formats[:markdown] = { :name => "Markdown", :regexp => /mkdn?|mdown|markdown/, :reverse_links => false }
