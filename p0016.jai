main :: () {
    digits: [..] u8;
    array_add(*digits, 1);

    for 1..1000 {
        carry: u8 = 0;
        for *d : digits {
            val := (d.* * 2) + carry;
            d.* = val % 10;
            carry = val / 10;
        }
        if carry > 0 {
            array_add(*digits, carry);
        }
    }

    sum: u64 = 0;
    for d : digits {
        sum += d;
    }

    print("Sum of digits : %\n", sum);
}

#import "Basic";
