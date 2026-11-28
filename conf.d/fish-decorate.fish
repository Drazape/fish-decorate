function _fish-decorate_uninstall --on-event=fish-decorate_uninstall --description='Remove all sub-functions'
    rm -- ~/.config/fish/functions/_help-text_*.fish
end

function _fish-decorate_install --on-event=fish-decorate_install --description='Correct sub-function file-names'
    cd ~/.config/fish/functions/
    for file in help-text/**.fish
        mv -- {$file} _(string replace --all -- / _ {$file})
    end
    rm -r -- ./help-text/
    prevd
end

function _fish-decorate_update --on-event=fish-decorate_update --description='Update sub-function file-names'
    _fish-decorate_uninstall
    _fish-decorate_install
end
