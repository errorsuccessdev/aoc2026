package aoc2026

import "core:fmt"
import "core:os"
import "core:slice"

// Part 2 solution
rearrange :: proc(input: []byte) -> ([]u8, int)
{
    values := "rvbgyo"
    output := make([]u8, len(input))
    outputIndex := 0
    for v in 0..<len(values)
    {
        for i in 0..<len(input)
        {
            if input[i] == values[v]
            {
                output[outputIndex] = values[v]
                outputIndex += 1
            }
        }
    }
    return output, len(output)
}

main :: proc()
{
    path: [6]u8 = "oygbvr" // We start at "r"

    stupidlyLargeBufferSize :: 10000
    file, openErr := os.open("route.txt")
    assert(openErr == os.ERROR_NONE)
    defer os.close(file)
    data: [stupidlyLargeBufferSize]byte
    len, readErr := os.read(file, data[:])
    assert(readErr == os.ERROR_NONE)

    instructions, ilen := rearrange(data[:len])

    totalDistance := 0
    for i in 0..<ilen
    {
        instruction := instructions[i]
        distance := 0
        //fmt.println(string(path[:]))
        for waypoint in path
        {
            distance += 1
            if instruction == waypoint
            {
                break
            }
        }
        slice.rotate_left(path[:], distance)
        //fmt.printfln("For instruction %c took %d steps", instruction, distance)
        totalDistance += distance
    }
    fmt.printfln("Total %d steps", totalDistance)
}