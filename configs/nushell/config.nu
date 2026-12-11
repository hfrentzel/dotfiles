$env.config.buffer_editor = "nvim"

alias ll = ^ls -hlAF --color=auto
alias g = git
alias v = nvim
alias :q = exit

$env.config.shell_integration.osc133 = false
$env.config.table.mode = "none"
$env.config.status_line.enable = false

$env.config.history.file_format = "sqlite"
$env.config.history.isolation = true
$env.config.history.path = $nu.home-dir + "/.local/share/nu/"

if $nu.os-info.name == 'windows' {
    $env.XDG_CONFIG_HOME = $env.USERPROFILE + "/AppData/Roaming"
} else {
    $env.XDG_CONFIG_HOME = $env.HOME + "/.config"
}
$env.RIPGREP_CONFIG_PATH = $env.XDG_CONFIG_HOME + "/ripgrep/config"
$env.PYTHONSTARTUP = $env.XDG_CONFIG_HOME + "/python/startup.py"
$env.FZF_DEFAULT_OPTS = "--height 20% --layout=reverse"
$env.CARGO_HOME = $nu.home-dir + "/.local/share/cargo"
$env.RUSTUP_HOME = $nu.home-dir + "/.local/share/rustup"

$env.config.keybindings ++= [
    {
        name: insert_last_token
        modifier: alt
        keycode: char_.
        mode: emacs
        event: [
            { edit: InsertString, value: " !$" }
            { send: Enter }
        ]
    }
]

$env.PROMPT_COMMAND_RIGHT = {||
    # create a right prompt in magenta with green separators and am/pm underlined
    let time_segment = ([
        (ansi reset)
        (ansi magenta)
        (date now | format date '%D %H:%M:%S') # try to respect user's locale
    ] | str join | str replace --regex --all "([/:])" $"(ansi green)${1}(ansi magenta)")

    let last_exit_code = if ($env.LAST_EXIT_CODE != 0) {([
        (ansi rb)
        ($env.LAST_EXIT_CODE)
    ] | str join)
    } else { "" }

    ([$last_exit_code, (char space), $time_segment] | str join)
}

source ($nu.default-config-dir | path join "utilities.nu")
source ~/.cache/zoxide.nu
