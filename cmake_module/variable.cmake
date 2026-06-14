function(
    print_arguments # Must be called after calling ``cmake_parse_arguments``
        prefix
        options
        one_value_keywords
        multi_value_keywords
)
    foreach(ITEM IN LISTS options one_value_keywords)
        message("${prefix}_${ITEM}=${${prefix}_${ITEM}}")
    endforeach()
    foreach(ITEM IN LISTS multi_value_keywords)
        message("${prefix}_${ITEM}=${${prefix}_${ITEM}}")
    endforeach()
    message("${prefix}_UNPARSED_ARGUMENTS=${${prefix}_UNPARSED_ARGUMENTS}")
endfunction()