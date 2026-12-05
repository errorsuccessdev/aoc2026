package aoc2026

import "core:fmt"
import "core:strings"
import "core:os"

width, height: int
array: string

main :: proc()
{
    data, readErr := os.read_entire_file("../forest.txt", context.allocator)
    assert(readErr == os.ERROR_NONE)
    input := strings.clone_from_bytes(data)

    width = 0
    for i in input
    {
        if i == '\n'
        {
            break
        }
        width += 1
    }
    height = (input[len(input) - 1] == '\n') ? 0 : 1
    for i in input
    {
        if i == '\n'
        {
            height += 1
        }
    }
    //fmt.printfln("Width %d height %d", width, height)

    array, _ = strings.remove_all(input, "\n")

    getchar :: proc(x, y: int) -> u8
    {
        return array[(y * width) + x]
    }

    squares := 0
    for y in 0..<height
    {
        for x in 0..<width
        {
            c := getchar(x, y)
            if c == '#'
            {
                for i in 1..<width-x
                {
                    c1 := getchar(x + i, y)
                    if y + i < height
                    {
                        c2 := getchar(x, y + i)
                        if c1 == '#' && c2 == '#'
                        {
                            if getchar(x + i, y + i) == '#'
                            {
                                squares += 1
                            }
                        }
                    }
                }
            }
        }
    }
    fmt.printfln("Found %d squares", squares)
}   