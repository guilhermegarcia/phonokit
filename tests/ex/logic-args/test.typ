#import "/lib.typ": *

// number-dy never had any effect and was removed
#assert-panic(() => ex(number-dy: 1em)[a])
#ex[a]
