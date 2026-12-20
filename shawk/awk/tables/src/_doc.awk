# <doc>
function print_help() {
print sprintf("%s - data model compiler", SCRIPT_NAME())
print ""
print use_str()
print ""
print "Compiles data descriptions into a type system in awk. 'Compiles in awk'"
print "means it generates awk source code for setters/getters for each data"
print "field, along with functions to create a variable of a certain type of"
print "data, check the type of a variable, and a db to remember the values of"
print "all fields for all variables created."
print ""
print "E.g. the following describes the data model for this program itself:"
print ""
print "start"
print "prefix tables"
print ""
print "defn  prefix"
print "field name"
print ""
print "defn  defn"
print "field name"
print "field field[]"
print ""
print "defn  field"
print "field name"
print "field is_arr"
print "end"
print ""
print "The user must define an error function which the generated code can call."
print "With the provided example the function looks like: tables_errq(msg)"
print ""
print "[] after the field name indicates it's an array."
print ""
print "A 'prefix_all' option can appear under 'prefix' and when that's the case"
print "all function names get prefixed. E.g. instead of defn_*() and field_*()"
print "it'd be tables_defn_*() and tables_field_*() per the above example."
print ""
print "If 'prefix_all' is not present, the function names for all defn elements"
print "are not prefixed. Type names are always prefixed. If 'prefix' is not"
print "given, it defaults to 'tbl'"
print ""
print "To understand how this all fits together, it's best to look at the"
print "tables_*(), prefix_*(), defn_*(), and field_*() functions in the source"
print "of this script."
print ""
print "Options:"
print "-vFsm=1     - print the fsm grammar"
print "-vVersion=1 - version information"
print "-vHelp=1    - this screen"
exit_success()
}
function print_fsm() {
	print DESCRIPT_FSM()
	exit_success()
}
function print_version() {
	print sprintf("%s %s", SCRIPT_NAME(), SCRIPT_VERSION())
	exit_success()
}
function use_str() {
	return sprintf("Use: %s <tables-file>", SCRIPT_NAME())
}
function print_use_try() {
	pstderr(use_str())
	pstderr(sprintf("Try: %s -vHelp=1", SCRIPT_NAME()))
	exit_failure()
}
# </doc>
