package aoc2026

import "core:fmt"
import "core:os"
import "core:math"

main :: proc()
{
    stupidlyLargeBufferSize :: 10000
    file, openErr := os.open("numbers.txt")
    assert(openErr == os.ERROR_NONE)
    defer os.close(file)
    data: [stupidlyLargeBufferSize]byte
    len, readErr := os.read(file, data[:])
    assert(readErr == os.ERROR_NONE)
    numbers: [stupidlyLargeBufferSize]u8
    numbersLen := 0
    for i in 0..<len
    {
        if data[i] >= '0' && data[i] <= '9'
        {
            numbers[numbersLen] = data[i] - '0'
            numbersLen += 1
        }
    }

    numberPlaces := 3
    maxValue :: 1000
    ids: [stupidlyLargeBufferSize]int
    idIndex := 0
    numbersIndex := 0
    for
    {
        temp: int
        for i := numberPlaces - 1; i >= 0; i -= 1
        {
            temp += int(math.pow(10.0, f32(i))) *
                int(numbers[numbersIndex])
            numbersIndex += 1
        }
        if numbersIndex > numbersLen
        {
            break
        }
        ids[idIndex] = temp
        idIndex += 1
    }
    count: [maxValue]int
    for i in 0..<idIndex
    {
        id := ids[i]
        count[id - 1] += 1
    }
    for i in 0..<maxValue
    {
        if count[i] > 5
        {
            fmt.printfln("Count of id %d is %d", i + 1, count[i])
        }
    }

    getTopId :: proc(maxValue: int, count: []int, idsToSkip: []int) ->
        (topId: int)
    {
        topValue: int
        outer: for i in 0..<maxValue
        {
            for s in idsToSkip
            {
                if i + 1 == s
                {
                    continue outer
                }
            }
            if count[i] > 0
            {
                if count[i] > topValue
                {
                    topValue = count[i]
                    topId = i + 1
                }
            }
        }
        return
    }
    top3Ids: [3]int
    for &id in top3Ids
    {
        id = getTopId(maxValue, count[:], top3Ids[:])
    }
    fmt.print("Top 3 IDs: ")
    idMul := 1
    for id in top3Ids
    {
        fmt.printf("%d, ", id)
        idMul *= id
    }
    fmt.printfln("\nTop 3 multiplied value is %d", idMul)

    getBotId :: proc(maxValue: int, count: []int, idsToSkip: []int) ->
        (botId: int)
    {
        botValue := maxValue
        outer: for i in 0..<maxValue
        {
            for s in idsToSkip
            {
                if i + 1 == s
                {
                    continue outer
                }
            }
            if count[i] > 0
            {
                if count[i] < botValue
                {
                    botValue = count[i]
                    botId = i + 1
                }
            }
        }
        return
    }
    bot3Ids: [3]int
    for &id in bot3Ids
    {
        id = getBotId(maxValue, count[:], bot3Ids[:])
    }
    fmt.print("Bottom 3 IDs: ")
    idMul = 1
    for id in bot3Ids
    {
        fmt.printf("%d, ", id)
        idMul *= id
    }
    fmt.printfln("\nBottom 3 multiplied value is %d", idMul)
}