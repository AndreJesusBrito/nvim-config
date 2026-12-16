# André Jesus Brito's Neovim config

This is my Neovim config, based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim).
For now it still uses [lazy.nvim]("https://github.com/folke/lazy.nvim") to keep backward compatible with nvim versions before 0.12

## Design

### Structure
One idea (time will tell if was good) I had was to place all the configurations for autocmds, keymaps and options each on their files inside functions.
Then, when a plugin loads, it just calls the respective functions to apply to the configuration.

```
nvim
├── lua
│   └── ajb
│       ├── autocmds.lua
│       ├── keymaps.lua
│       ├── options.lua
│       └── plugins.lua
└── init.lua
```

In my opinion this is a good pattern as is easy to locate where each piece should go, keeps it simple and doesn't compromise on the flexibility as the configuration grows.
Feel free to take it for your own config if you like it :)

### Philosophy
Keep it simple and stick mostly to the (Neo)Vim defaults as possible.
The reasons are:
 - sometimes I use vim in servers and I want to still be proficient in them without customization.
 - the less plugins we have, the more reduced the supply chain attack exposure is.
 - minimizes maintenance and avoids constant config migrations.
 - Neovim comes with many useful features by default and new ones coming every release. Some plugins can be skipped with some learning.
 - despite not being that significant, save disk space and improve performance.

## License
MIT
