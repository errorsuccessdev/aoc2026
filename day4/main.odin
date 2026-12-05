package aoc2026

import "core:fmt"
import "core:strings"
import "core:os"
import "core:c/libc"

checkEveryNChars :: proc(str: string, startIndex, n: int) -> bool
{
    counter := n
    prev: u8 = 0
    for i in startIndex..<len(str)
    {
        if counter % n == 0 && str[i] != '?'
        {
            if prev != 0 && str[i] != prev
            {
                return false
            }
            prev = str[i]
        }
        counter += 1
    }
    return true
}

main :: proc()
{
    data, readErr := os.read_entire_file("barcodes.txt", context.allocator)
    assert(readErr == os.ERROR_NONE)
    input := strings.clone_from_bytes(data)

    total := 0
    for str in strings.split_lines_iterator(&input)
    {
        n := 0
        nMatching: for
        {
            n += 1
            for i in 0..<n
            {
                if !checkEveryNChars(str, i, n)
                {
                    continue nMatching
                }
            }
            break
        }
        total += n
    }
    fmt.printfln("Total length of codes needed is %d", total)
}