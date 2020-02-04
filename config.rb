# always include this:
Gollum::Page.send :remove_const, :FORMAT_NAMES if defined? Gollum::Page::FORMAT_NAMES

# first remove all markups:
Gollum::Markup.formats.clear

# and then define the sole markup to be supported:
Gollum::Markup.formats[:ghmd] = {
  :name => "GIThub-Markdown",
  :format => "Markdown",
  :regexp => /ghmd/,
  :reverse_links => false
}
Gollum::Markup.formats[:wiki] = { :name => "vimWiki", :format => "Markdown", :regexp => /wiki/, :reverse_links => true }

Gollum::Markup.formats[:md] = { :name => "Markdown", :format => "Markdown", :regexp => /md|mkdn?|mdown|markdown/, :reverse_links => false }
