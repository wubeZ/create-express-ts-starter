# Records docs/demo.gif. Run from the repo root: vhs docs/demo.tape
Output docs/demo.gif

Require npx
Require npm

Set Shell "bash"
Set FontSize 18
Set Width 1100
Set Height 560
Set Padding 24
Set Theme "Catppuccin Mocha"
Set TypingSpeed 45ms

Hide
Type "rm -rf /tmp/demo && mkdir /tmp/demo && cd /tmp/demo && export PS1='$ ' npm_config_yes=true && clear"
Enter
Show

Type "npx @easy-starters/create-express-ts-starter my-api"
Sleep 400ms
Enter
Wait+Screen@180s /To start the project/
Sleep 2s

Type "cd my-api && npm test"
Sleep 400ms
Enter
Wait+Screen@60s /Duration/
Sleep 3s
