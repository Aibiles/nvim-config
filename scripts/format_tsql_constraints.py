"""Lay out ALTER TABLE foreign keys after sql-formatter."""

import re
import sys


IDENTIFIER = r'(?:[a-z_#@][\w$#@]*|\[(?:[^\]]|\]\])+\]|"(?:[^"]|"")+")'
QUALIFIED_NAME = rf"{IDENTIFIER}(?:\s*\.\s*{IDENTIFIER})*"
COLUMNS = rf"\(\s*{IDENTIFIER}(?:\s*,\s*{IDENTIFIER})*\s*\)"

TOKENS = re.compile(
    rf'''(?P<foreign_key>
        ^(?P<indent>[ \t]*)
        (?P<table>ALTER\s+TABLE\s+{QUALIFIED_NAME})
        \s+(?P<constraint>ADD\s+CONSTRAINT\s+{IDENTIFIER})
        \s+(?P<key>FOREIGN\s+KEY\s*{COLUMNS})
        \s+(?P<reference>REFERENCES\s+{QUALIFIED_NAME})
        (?:\s*(?P<columns>{COLUMNS}))?
    )
    |(?P<comment>/\*)
    |--[^\n]*|'(?:[^']|'')*(?:'|\Z)|{IDENTIFIER}
    ''',
    re.IGNORECASE | re.MULTILINE | re.VERBOSE,
)
COMMENT_BOUNDARY = re.compile(r"/\*|\*/")


def format_foreign_keys(sql):
    parts = []
    cursor = search_from = 0
    while match := TOKENS.search(sql, search_from):
        search_from = match.end()
        if match["comment"]:
            depth = 1
            for boundary in COMMENT_BOUNDARY.finditer(sql, search_from):
                depth += 1 if boundary[0] == "/*" else -1
                if depth == 0:
                    search_from = boundary.end()
                    break
            else:
                break
        elif match["foreign_key"]:
            indent = match["indent"]
            columns = f' {match["columns"]}' if match["columns"] else ""
            parts.extend((
                sql[cursor:match.start()],
                f'{indent}{match["table"]}\n',
                f'{indent}{match["constraint"]}\n',
                f'{indent}  {match["key"]}\n',
                f'{indent}  {match["reference"]}{columns}',
            ))
            cursor = match.end()
    parts.append(sql[cursor:])
    return "".join(parts)


if __name__ == "__main__":
    sys.stdout.write(format_foreign_keys(sys.stdin.read()))
