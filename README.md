# EXTEMPORE.nvim

A NeoVim plugin for the brilliant [extempore](https://extemporelang.github.io/)!

This includes syntax and indent files, as well as sending code to your extempore instance (with python).

You can install this plugin easily with [lazy.nvim](https://lazy.folke.io/):

```lua
{
  'gotalovefiracode/extempore.nvim',
  -- optional lazy loading
  ft = 'extempore'
}
```

Lazy loading shouldn’t be necessary though, as the plugin already lazy-loads itself.

Here are the keybinds and commands you should know:

- `<Leader>o`: `ExtemporeOpenConnection`, open a connection to Extempore
- `<Leader>x`: `ExtemporeCloseConnection`, close the connection to Extempore
- `<Leader>w`: `ExtemporeSendEnclosingBlock`, send the enclosing block to Extempore (mostly use this)
- `<Leader>a`: `ExtemporeSendEntireFile`, send the entire file to Extempore
- `<Leader>s`: `ExtemporeSendSelection`, send the selection to Extempore

Have fun!

* * *

This is a fork from the [vim version](https://github.com/timburgess/extempore.vim) by timburgess.
