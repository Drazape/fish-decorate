#!/usr/bin/env fish
if test (count {$argv}) -ge 1
    set --function -- root_dir {$argv[1]}/
else
    set --function -- remote usr/local/
end

# get from the remote GitHub repository
if set --query --local -- remote
    if ! fish_is_root_user
        echo (status basename): 'Must be ran as root'
        return 1
    end
    # Setup Cleanup
    function cleanup_temporary_repository --description='Nuke temporary repository on exit' --on-event=fish_exit
        rm -rf -- {$repository_dir}
    end

    begin
        set --local -- proj_name fish-decorate
        set --local -- repository_dir {$proj_name}-(random)
        git --filter=blob:none https://github.com/Drazape/{$proj_name}.git "$repository_dir" || return 2
        cd {$repository_dir}
    end
end

# Populate
function install-components --description='Install a component of the program' --argument-names source_dir vendor_dir --inherit-variable root_dir
    for source in "$root_dir"{$source_dir}/**.fish
        set --local -- output_path (string replace -- "$root_dir$source_dir/" '' "$source")
        if test "$source_dir" = functions
            set -- output_path (string replace --all -- / _ "$output_path")
            set -- output_path (string replace --regex -- '^help-text_' '_help-text_' "$output_path")
        end
        install -D --mode=644 -- "$source" "$out/$remote/share/fish/vendor_$vendor_dir.d/$output_path"
    end
end

install-components functions functions
install-components completions completions
install-components conf.d conf
