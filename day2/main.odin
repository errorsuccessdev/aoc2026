package aoc2026

import "core:fmt"
import "core:os"

rotate :: proc(path: ^[6]u8)
{
    first := path[0]
    for i in 1..<len(path)
    {
        path[i - 1] = path[i]
    }
    path[len(path)-1] = first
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

    totalDistance := 0
    for i in 0..<len
    {
        instruction := data[i]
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
        for d in 0..<distance
        {
            rotate(&path)
        }
        //fmt.printfln("For instruction %c took %d steps", instruction, distance)
        totalDistance += distance
    }
    fmt.printfln("Total %d steps", totalDistance)
}