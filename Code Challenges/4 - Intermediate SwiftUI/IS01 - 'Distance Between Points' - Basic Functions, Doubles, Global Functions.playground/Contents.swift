//  🏔️ MTECH Code Challenge IS01: "Distance Between Points"
//  Concept: Practice converting mathematical formulae into Swift functions and working with doubles.

//  Instructions:
    //  Create a function that finds the distance between two points on an x,y plane.
    //  The function will take in 4 paramaters as doubles (x1,y1,x2,y2)
    //  It will return the distance as a double
    //  Most likely you do not know the formula for finding the distance between two points. Google it.

//  ⌺ Black Diamond Challenge:
    //  Create a struct called "Point" that holds the x and y values of each point, then use instances of Point to calculate the distance.

import Foundation

func distanceBetweenPoints(point1: Point, point2: Point) -> Double {
    return sqrt(pow(point2.xPos - point1.xPos, 2) + pow(point2.yPos - point1.yPos, 2))
}

struct Point {
    var xPos: Double
    var yPos: Double
}

var point1 = Point(xPos: 1, yPos: 2)
var point2 = Point(xPos: 1, yPos: 3)

print(distanceBetweenPoints(point1: point1, point2: point2))
