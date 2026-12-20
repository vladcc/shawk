BEGIN {
	main()
}

function tables_errq(msg) {
	print sprintf("test error: %s", msg)
}

function test_err() {
	print "# <errors>"
	tables_defn_get("foo")
	tables_defn_get_name("foo")
	tables_defn_set_name("foo")

	tables_defn_add_field("foo")
	tables_defn_count_field("foo")
	tables_defn_get_field("foo")
	tables_defn_set_field("foo")

	print ""

	tables_field_get("bar")
	tables_field_get_name("bar")
	tables_field_set_name("bar")
	tables_field_get_is_arr("bar")
	tables_field_set_is_arr("bar")
	print "# </errors>"
}

function test_gen(    _defn_id, _fld_id) {
	print "# <gen>"
	print "1"
	_defn_id = tables_defn_new()
	tables_defn_set_name(_defn_id, "test-defn")
	print _defn_id
	tables_defn_get_name(_defn_id)
	print tables_defn_new()
	print tables_defn_new()
	print ""
	_fld_id = tables_field_new()
	tables_field_set_name(_fld_id, "test-field")
	print _fld_id
	tables_field_get_name(_fld_id)
	print tables_field_new()
	print tables_field_new()
	tables_clear()
	print "2"
	print tables_defn_new()
	tables_defn_get_name(_defn_id)
	print tables_defn_new()
	print tables_defn_new()
	print ""
	print tables_field_new()
	tables_field_get_name(_fld_id)
	print tables_field_new()
	print tables_field_new()
	tables_clear()
	print "3"
	print tables_defn_new()
	tables_defn_get_name(_defn_id)
	print tables_defn_new()
	print tables_defn_new()
	print ""
	print tables_field_new()
	tables_field_get_name(_fld_id)
	print tables_field_new()
	print tables_field_new()
	print "# </gen>"
}

function main() {
	test_err()
	test_gen()
}
