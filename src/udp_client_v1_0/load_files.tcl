proc load_files {core_path output_path project_name} {
    # Procedure body using arg_name

    set surf_path $core_path/surf

    set filesList [glob $core_path/*.vhd]
    add_files -norecurse $filesList

    set filesList {}
    set filesList [glob $surf_path/*.vhd]
    add_files -norecurse $filesList
    set_property library surf [get_files $filesList]

    #set_property top rtdi_udp [current_fileset]
    set_property top udp_client [get_filesets sources_1]
    remove_unreferenced
}

proc remove_unreferenced {} {
    set used_list [split [get_files -compile_order sources -used_in synthesis ] " "]
    set file_list [split [get_files] " " ]
    set removal_list {}

    foreach element $file_list {
        if {[lsearch -exact $used_list $element] == -1} {
            lappend removal_list $element
        }
    }
    remove_files [join $removal_list]
}


