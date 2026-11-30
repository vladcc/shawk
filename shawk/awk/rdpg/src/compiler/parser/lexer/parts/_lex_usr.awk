# <lex_usr>
# <public>
function lex_usr_init(fname) {
	_lu_read_file(fname)
	lex_init()
}

function lex_usr_get_pos_str(line_num, line_pos) {
	return _lu_make_pos_str(line_num, line_pos)
}

function lex_usr_err_print(msg)  {_lu_err_print(msg)}
function lex_usr_err_quit(msg)   {_lu_err_quit(msg)}

# <private>
function _lu_read_file(name,    _res) {
	delete _B_lu_file_text
	_B_lu_file_name = name
	_B_lu_file_curr_ln = 0
	_B_lu_file_text_len = 0

	while ((_res = (getline _B_lu_file_text[++_B_lu_file_text_len] < name)) > 0)
		continue

	if (_res != 0) {
		error_quit(sprintf("reading file '%s' failed with code %s",
			name, _res))
	}

	# last line will be empty because (0 == _res)
	--_B_lu_file_text_len
	close(name)
}

function _lu_get_curr_file_name() {
	return _B_lu_file_name
}

function _lu_make_pos_str(line_num, line_pos,    _pref, _line, _point) {
    _pref = sprintf("    %d | ", line_num)
	_line = (_B_lu_file_text[line_num] "\n")
	_point = substr(_line, 1, line_pos - 1)
	_line = (_pref _line)
	gsub("[^[:space:]|]", " ", _pref)
	gsub("[^[:space:]]|\\n", " ", _point)
	_point = (_pref _point)
	return (_line _point "^")
}
# </private>

function lex_usr_get_line() {
	if (_B_lu_file_curr_ln < _B_lu_file_text_len)
		return (_B_lu_file_text[++_B_lu_file_curr_ln] "\n")
	return ""
}

function lex_usr_on_unknown_ch() {
	_lu_err_quit(sprintf("unknown character '%s'", lex_curr_ch()))
}
function lex_usr_on_comment() {
	if (lex_read_line())
		return lex_next()
	else
		return TOK_EOI()
}
function lex_usr_get_word(    _ch) {
	lex_save_init()

	if (_lu_is_name_part(_ch = lex_curr_ch())) {
		lex_save_curr_ch()
		while (_lu_is_name_part(_ch = lex_peek_ch())) {
			lex_read_ch()
			lex_save_curr_ch()
		}

		if (!_lu_is_upped(_ch) && !_lu_is_lower(_ch))
			_lu_err_quit(sprintf("name must contain at least one letter"))
		else
			lex_read_ch()
	}

	if (_lu_is_upped(_ch))
		return _lu_get_term()
	else if (_lu_is_lower(_ch))
		return _lu_get_nont()
	else
		return TOK_ERROR()
}
# </public>

# <private>
function _lu_is_upped(ch) {return (ch >= "A" && ch <= "Z")}
function _lu_is_lower(ch) {return (ch >= "a" && ch <= "z")}
function _lu_is_digit(ch) {return (ch >= "0" && ch <= "9")}
function _lu_is_name_part(ch) {return "_" == ch || _lu_is_digit(ch)}
function _lu_is_term_rest(ch) {return _lu_is_upped(ch) || _lu_is_name_part(ch)}
function _lu_is_nont_rest(ch) {return _lu_is_lower(ch) || _lu_is_name_part(ch)}

function _lu_msg_pos_pretty(msg) {
    return sprintf("%s\n%s", msg,
		_lu_make_pos_str(lex_get_line_num(), lex_get_tok_pos()))
}

function _lu_err_print(msg) {
	parsing_error_set()
    error_print(sprintf("%s:%d:%d\n%s", _lu_get_curr_file_name(),
		lex_get_line_num(), lex_get_tok_pos(), _lu_msg_pos_pretty(msg)))
}
function _lu_err_quit(msg) {
    _lu_err_print(msg)
    exit_failure()
}

function _lu_get_term(    _ch) {
	while (1) {
		lex_save_curr_ch()
		_ch = lex_peek_ch()
		if (_lu_is_term_rest(_ch))
			lex_read_ch()
		else
			break
	}

	if (lex_is_next_ch_cls(CH_CLS_WORD())) {
		lex_read_ch()
		_lu_err_quit("non-upper case in a terminal symbol")
	}

	return TERM()
}

function _lu_get_nont(    _ch) {
	while (1) {
		lex_save_curr_ch()
		_ch = lex_peek_ch()
		if (_lu_is_nont_rest(_ch))
			lex_read_ch()
		else
			break
	}

	if (lex_is_next_ch_cls(CH_CLS_WORD())) {
		lex_read_ch()
		_lu_err_quit("non-lower case in a non-terminal symbol")
	}

	return (!lex_is_saved_a_keyword() ? NONT() : lex_get_saved())
}
# </private>
# </lex_usr>
