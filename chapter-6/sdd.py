import math


def ssd_wearing_out(mb):
    s = (128 * math.pow(10, 15)) / (mb * math.pow(10, 6))
    print(str(round(s)) + " s")
    min = s / 60
    print(str(round(min)) + " min")
    h = min / 60
    print(str(round(h)) + " h")
    days = h / 24
    print(str(round(days)) + " days")
    years = days / 365
    print(str(round(years)) + " years")


ssd_wearing_out(470)
