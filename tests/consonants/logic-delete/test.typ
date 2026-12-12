#import "/lib.typ": *

// Positions outside the chart used to be ignored silently
#assert-panic(() => consonants("english", delete-cols: (-1,)))
#assert-panic(() => consonants("english", delete-cols: (12,)))
#assert-panic(() => consonants("english", delete-rows: (8,)))
#assert-panic(() => consonants("english", delete-rows: (-1,)))
#assert-panic(() => consonants("english", delete-cols: ("1",)))

// The edges of the chart are valid
#consonants("english", delete-cols: (0, 11), delete-rows: (0, 7))
