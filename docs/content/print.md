    # `print` cannot access the command hierarchy by itself.
    # to make it aware, execute the following command prior to calling `print`:
    # `set -- _current_command_hierarchy (status -- current-function) <current-subcommand>`

    # it is recommended to keep setting local command hierarchies by expanding on the previous value.
    # Do not prefix the value with the hierarchy.

