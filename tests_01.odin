validate_parentheses :: proc(s: string) -> bool {
    local_array := make([dynamic]rune)
    defer delete(local_array)

    pairs := make(map[rune]rune)
    defer delete(pairs)

    pairs[')'] = '(' 
    pairs[']'] = '[' 
    pairs['}'] = '{'

    for val in s {
        switch val {
            case '(', '[', '{':
                append(&local_array, val)
            case ')', ']', '}':
                n := len(local_array)
                if n == 0 || local_array[n-1] != pairs[val] {
                    return false
                }
                p_list.pop(&local_array)
            case:
                // do nothing
        }
    }

    return len(local_array) == 0
}
