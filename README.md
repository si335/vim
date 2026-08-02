## About
This is my configuration for speedy LaTeX typesetting in Vim using snippets. To see an example of such a workflow, check out Elijan Mastnak's [tutorial](https://ejmastnak.com/tutorials/vim-latex/intro/), which in turn is inspired by this [post](https://castel.dev/post/lecture-notes-1/).  
My Vim customisation (`.vimrc`) is informed by the tips in the book [Practical Vim](https://pragprog.com/titles/dnvim2/practical-vim-second-edition/). Many of the snippets here (`tex.snippets`) are drawn from Gilles Castel's [file](https://github.com/gillescastel/latex-snippets).

## Dependencies
For my files to work on your machine, you first need to have:
- [Vim](https://www.vim.org/) (I use vim-gtk3 from apt)
- [Vundle](https://github.com/vundlevim/vundle.vim)
- [VimTeX](https://github.com/lervag/vimtex), [UltiSnips](https://github.com/SirVer/ultisnips) (download these with Vundle)
- All the other optional plugins that are called at the beginning of my `.vimrc` file -- either download these with Vundle, or if you don't wish to use them, comment out their lines in `.vimrc`.
 
The intent is to compile LaTeX with [zathura](https://pwmt.org/projects/zathura/), which can be downloaded from apt. To make zathura your default pdf viewer, open `~/.config/mimeapps.list` and add the following line:
```
application/pdf=org.pwmt.zathura.desktop
```
If you want a different pdf viewer, modify the following line in `.vimrc` accordingly:
```
let g:vimtex_view_method = 'zathura'
```

## Installation
1. Download the files with
```    
git clone https://github.com/si335/vim
```
2. Put `.vimrc` in your home directory (`~`)
3. Put `tex.snippets` in your UltiSnips directory (`~/.vim/UltiSnips/`)

## Contributing
Any suggestions for improvements are very welcome. Please email me or create a pull request.
