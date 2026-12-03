$env.config.show_banner = false
# $env.config.rm.always_trash = true

def --env y [...args] {
	let tmp = (mktemp -t "yazi-cwd.XXXXXX")
	yazi ...$args --cwd-file $tmp
	let cwd = (open $tmp)
	if $cwd != "" and $cwd != $env.PWD {
		cd $cwd
	}
	rm -fp $tmp
}

# $env.config.shell_integration = {
#   osc2                   : true
#   osc7                   : true
#   osc8                   : true
#   osc9_9                 : true
#   osc133                 : true
#   osc633                 : true
#   reset_application_mode : true
# }

$env.config.completions.case_sensitive = false
$env.config.completions.quick = true      # set to false to prevent auto-selecting completions
$env.config.completions.partial = true    # set to false to prevent partial filling of the prompt
$env.config.completions.algorithm = "fuzzy"
$env.config.completions.external.enable = true
$env.config.completions.external.max_results = 100
