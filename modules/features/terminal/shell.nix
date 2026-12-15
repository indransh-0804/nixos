let 
  myAlias = {
     svim   = "sudo -E nvim";
     cat    = "bat";
     cd = "z";
     "..." = "cd ../..";
     "...." = "cd ../../..";

     # -- eza aliases --

     # basic listings
     ls    = "eza";                        # standard list
     l     = "eza -1";                     # one column
     la    = "eza -1a";                    # one column with hidden files
     ll    = "eza -l --icons always";                     # long format
     lla   = "eza -la --icons always";                    # long format with hidden files

     # filtered listings
     ld    = "eza -D";                     # directories only
     lld   = "eza -lD";                    # long format, directories only
     lf    = "eza -f";                     # files only
     llf   = "eza -lf";                    # long format, files only

     # sort variants
     lsz   = "eza -l --sort=size";         # sort by size
     lsx   = "eza -l --sort=extension";    # sort by extension
     ltm   = "eza -l --sort=modified";     # sort by modified time
     lcr   = "eza -l --sort=created";      # sort by created time

     # git-aware
     lgit  = "eza -l --git";               # show git status
     lx    = "eza -lbhHigUmuS --git";      # extended info with git

     # tree (default depth 3)
     lt    = "eza --tree --level=3";       # tree, depth 3 by default
     lta   = "eza -a --tree --level=3";    # tree with hidden files, depth 3
     llt   = "eza -l --tree --level=3";    # long tree, depth 3
     llta  = "eza -la --tree --level=3";   # long tree with hidden files, depth 3
   };
in 
{
  flake.modules.homeManager.terminal = {
  programs.fish = {
   enable = true;

   interactiveShellInit = ''
     set -g fish_greeting
   '';

   shellAliases = myAlias;
   shellAbbrs = myAlias;

 };
};
}
