#!/bin/usr/awk -f

function foo_lex_usr_handle_slash() {}

function foo_lex_usr_get_word() {
	foo_lex_save_init()

	while (1) {

		foo_lex_save_curr_ch()

		if (foo_lex_is_next_ch_cls(G_CONST_ch_cls_word) ||
			foo_lex_is_next_ch_cls(G_CONST_ch_cls_num))
			foo_lex_read_ch()
		else
			break
	}

	return ((!foo_lex_is_saved_a_keyword()) ? \
		G_CONST_tok_id : foo_lex_get_saved())
}

function foo_lex_usr_get_number() {
	foo_lex_save_init()

	while (1) {

		foo_lex_save_curr_ch()

		if (foo_lex_is_next_ch_cls(G_CONST_ch_cls_num))
			foo_lex_read_ch()
		else
			break
	}

	return G_CONST_tok_num
}

function foo_lex_usr_on_unknown_ch() {
	print sprintf("error: line %d, pos %d: unknown char '%s'",
		foo_lex_get_line_num(), foo_lex_get_line_pos(), foo_lex_curr_ch())
	return FOO_TOK_ERROR()
}

function foo_lex_usr_get_line() {

	G_getline_code = (getline G_current_line < get_file_name())

	if (G_getline_code > 0) {
		return (G_current_line "\n")
	} else if (0 == G_getline_code) {
		return ""
	} else {
		print sprintf("error: file '%s': %s",
			get_file_name(), ERRNO) > "/dev/stderr"
		exit(1)
	}
}

function error_quit(msg) {
	print sprintf("lex.awk: error: %s", msg) > "/dev/stderr"
	exit(1)
}

function assert(expr_val, expr_str) {
	if (!expr_str)
			error_quit("assert() called without expr_str")
	if (!expr_val)
		error_quit(sprintf("%s is false", expr_str))
}

function _state_get(    _1, _2, _3, _4, _5, _6, _7, _8, _9, _10) {
	return         \
	(              \
	_1  _FOO_LEX_SEP() \
	_2  _FOO_LEX_SEP() \
	_3  _FOO_LEX_SEP() \
	_4  _FOO_LEX_SEP() \
	_5  _FOO_LEX_SEP() \
	_6  _FOO_LEX_SEP() \
	_7  _FOO_LEX_SEP() \
	_8  _FOO_LEX_SEP() \
	_9  _FOO_LEX_SEP() \
	_10 _FOO_LEX_SEP() \
	)
}

function process(    _st_local_a, _st_local_b, _st_lex) {

	foo_lex_init()
	foo_lex_next()

	assert("=\n" == __LB_AWK__foo_lex_line_str, "\"=\\n\" == __LB_AWK__foo_lex_line_str")
	assert("=" == __LB_AWK__foo_lex_curr_ch, "\"=\" == __LB_AWK__foo_lex_curr_ch")
	assert(FOO_CH_CLS_AUTO_1_() == __LB_AWK__foo_lex_curr_ch_cls_cache,
		   "FOO_CH_CLS_AUTO_1_() == __LB_AWK__foo_lex_curr_ch_cls_cache")
	assert(FOO_TOK_EQ() == __LB_AWK__foo_lex_curr_tok, "FOO_TOK_EQ() == __LB_AWK__foo_lex_curr_tok")
	assert(1 == __LB_AWK__foo_lex_line_num, "1 == __LB_AWK__foo_lex_line_num")
	assert(2 == __LB_AWK__foo_lex_line_pos, "2 == __LB_AWK__foo_lex_line_pos")
	assert(1 == __LB_AWK__foo_lex_tok_pos, "1 == __LB_AWK__foo_lex_tok_pos")
	assert("\n" == __LB_AWK__foo_lex_peek_ch, "\"\\n\" == __LB_AWK__foo_lex_peek_ch")
	assert("\n" == __LB_AWK__foo_lex_peeked_ch_cache, "\"\\n\" == __LB_AWK__foo_lex_peeked_ch_cache")
	assert("" == __LB_AWK__foo_lex_saved, "\"\" == __LB_AWK__foo_lex_saved")

	_st_local_a = _state_get( \
		"=\n",
		"=",
		FOO_CH_CLS_AUTO_1_(),
		FOO_TOK_EQ(),
		1,
		2,
		1,
		"\n",
		"\n",
		""                    \
	)
	_st_lex = foo_lex_state_get()
	assert(_st_local_a == _st_lex, "_st_local_a == _st_lex")

	_st_local_b = _state_get(            \
		__LB_AWK__foo_lex_line_str          = "foo",
		__LB_AWK__foo_lex_curr_ch           = "!",
		__LB_AWK__foo_lex_curr_ch_cls_cache = 777,
		__LB_AWK__foo_lex_curr_tok          = "baz",
		__LB_AWK__foo_lex_line_num          = 1000,
		__LB_AWK__foo_lex_line_pos          = 2000,
		__LB_AWK__foo_lex_tok_pos           = 1990,
		__LB_AWK__foo_lex_peek_ch           = "@",
		__LB_AWK__foo_lex_peeked_ch_cache   = "#",
		__LB_AWK__foo_lex_saved             = "zog" \
	)
	assert(_st_local_b != _st_lex, "_st_local_b != _st_lex")
	_st_lex = foo_lex_state_get()
	assert(_st_local_b == _st_lex, "_st_local_b == _st_lex")

	assert("foo" == __LB_AWK__foo_lex_line_str, "\"foo\" == __LB_AWK__foo_lex_line_str")
	assert("!" == __LB_AWK__foo_lex_curr_ch, "\"!\" == __LB_AWK__foo_lex_curr_ch")
	assert(777 == __LB_AWK__foo_lex_curr_ch_cls_cache, "777 == __LB_AWK__foo_lex_curr_ch_cls_cache")
	assert("baz" == __LB_AWK__foo_lex_curr_tok, "\"baz\" == __LB_AWK__foo_lex_curr_tok")
	assert(1000 == __LB_AWK__foo_lex_line_num, "1000 == __LB_AWK__foo_lex_line_num")
	assert(2000 == __LB_AWK__foo_lex_line_pos, "2000 == __LB_AWK__foo_lex_line_pos")
	assert(1990 == __LB_AWK__foo_lex_tok_pos, "1990 == __LB_AWK__foo_lex_tok_pos")
	assert("@" == __LB_AWK__foo_lex_peek_ch, "\"@\" == __LB_AWK__foo_lex_peek_ch")
	assert("#" == __LB_AWK__foo_lex_peeked_ch_cache, "\"#\" == __LB_AWK__foo_lex_peeked_ch_cache")
	assert("zog" == __LB_AWK__foo_lex_saved, "\"zog\" == __LB_AWK__foo_lex_saved")

	foo_lex_state_set(_st_local_a)
	_st_lex = foo_lex_state_get()
	assert(_st_local_a == _st_lex, "_st_local_a == _st_lex")
	assert(_st_local_b != _st_lex, "_st_local_b != _st_lex")

	assert("=\n" == __LB_AWK__foo_lex_line_str, "\"=\\n\" == __LB_AWK__foo_lex_line_str")
	assert("=" == __LB_AWK__foo_lex_curr_ch, "\"=\" == __LB_AWK__foo_lex_curr_ch")
	assert(FOO_CH_CLS_AUTO_1_() == __LB_AWK__foo_lex_curr_ch_cls_cache,
		   "FOO_CH_CLS_AUTO_1_() == __LB_AWK__foo_lex_curr_ch_cls_cache")
	assert(FOO_TOK_EQ() == __LB_AWK__foo_lex_curr_tok, "FOO_TOK_EQ() == __LB_AWK__foo_lex_curr_tok")
	assert(1 == __LB_AWK__foo_lex_line_num, "1 == __LB_AWK__foo_lex_line_num")
	assert(2 == __LB_AWK__foo_lex_line_pos, "2 == __LB_AWK__foo_lex_line_pos")
	assert(1 == __LB_AWK__foo_lex_tok_pos, "1 == __LB_AWK__foo_lex_tok_pos")
	assert("\n" == __LB_AWK__foo_lex_peek_ch, "\"\\n\" == __LB_AWK__foo_lex_peek_ch")
	assert("\n" == __LB_AWK__foo_lex_peeked_ch_cache, "\"\\n\" == __LB_AWK__foo_lex_peeked_ch_cache")
	assert("" == __LB_AWK__foo_lex_saved, "\"\" == __LB_AWK__foo_lex_saved")
}

function set_file_name(str) {__LB_AWK__file_name = str ? str : "/dev/stdin"}
function get_file_name() {return __LB_AWK__file_name}

function init() {
	# global variables for performance
	# avoids function calls and local variable creations

	G_CONST_ch_cls_word = FOO_CH_CLS_WORD()
	G_CONST_ch_cls_num = FOO_CH_CLS_NUMBER()
	G_CONST_tok_if = FOO_TOK_IF()
	G_CONST_tok_id = FOO_TOK_ID()
	G_CONST_tok_num = FOO_TOK_NUMBER()
	G_CONST_tok_eoi = FOO_TOK_EOI()
	G_CONST_tok_err = FOO_TOK_ERROR()
	G_current_line
	G_getline_code
}

function main(    _i, _fname) {
	if (ARGC > 1) {
		for (_i = 1; _i < ARGC; ++_i) {
			_fname = ARGV[_i]
			ARGV[_i] = ""

			set_file_name(_fname)
			process()
			close(get_file_name())
		}
	}
}

BEGIN {
	init()
	main()
}
