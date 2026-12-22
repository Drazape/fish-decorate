function print --description='Prefix output with set current command hierarchy' --no-scope-shadowing
    echo (format text dim {$_current_command_hierarchy}(format text color white ':')) {$argv}
end
