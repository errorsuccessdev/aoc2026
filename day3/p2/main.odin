package aoc2026

import "core:strings"
import "core:fmt"
import "core:os"

width, height: int
array: []u8

getchar :: proc(x, y: int) -> u8
{
    index := getindex(x, y)
    if x >= 0 && y >= 0 && index >= 0 && index < len(array)
    {
        return array[index]
    }
    return 0
}

getindex :: proc(x, y: int) -> int
{
    return (y * width) + x
}

Point :: struct { x, y: int }
drawSquare :: proc(points: []Point)
{
    for y in 0..<height
    {
        for x in 0..<width
        {
            pointFound := false
            for point in points
            {
                if point.x == x && point.y == y
                {
                    pointFound = true
                    break
                }
            }
            fmt.print((pointFound) ? "#" : ".")
        }
        fmt.println()
    }
}

checkForSquare :: proc(x1, y1, x2, y2: int) -> bool
{
    startIndex := getindex(x1, y1)
    stepOver := -(y2 - y1)
    stepDown := x2 - x1
    x3 := x2 + stepOver
    y3 := y2 + stepDown
    if getindex(x3, y3) <= startIndex || getchar(x3, y3) != '#'
    {
        return false
    }

    x4 := x3 - stepDown
    y4 := y3 + stepOver
    if getindex(x4, y4) <= startIndex || getchar(x4, y4) != '#'
    {
        return false
    }
    
    /*
    points: []Point = {{x1, y1}, {x2, y2}, {x3, y3}, {x4, y4}}
    drawSquare(points)
    fmt.println("===")
    */
    return true
}

checkForSquares :: proc(treeX, treeY: int) -> int
{
    squares := 0
    for y in treeY..<height
    {
        startX := (y == treeY) ? treeX + 1 : 0
        for x in startX..<width
        {
            if getchar(x, y) == '#' 
            {
                if checkForSquare(treeX, treeY, x, y)
                {
                    squares += 1 
                }
            }
        }
    }
    return squares
}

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

    str, _ := strings.remove_all(input, "\n")
    array = make([]u8, len(str))
    for i in 0..<len(str)
    {
        array[i] = str[i]
    }
    
    squares := 0
    for y in 0..<height
    {
        for x in 0..<width
        {
            if getchar(x, y) == '#' 
            {
                squares += checkForSquares(x, y)
            }
        }
    }
    fmt.printfln("Found %d squares", squares)
}