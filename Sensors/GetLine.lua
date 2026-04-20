local sensorInfo = {
	name = "GetLine",
	desc = "Return coordinates of arbitrary wide line ",
	author = "PepeAmpere",
	date = "2017-05-20",
	license = "notAlicense",
}

local EVAL_PERIOD_DEFAULT = -1 -- instant, no caching

function getInfo()
	return {
		period = EVAL_PERIOD_DEFAULT
	}
end

--haha

-- @description return updated position within map boundaries based on the orginal position and the vector update 
-- @argument OriginalPosition [Vec3] - position to be updated by vector
-- @argument VectorUpdate [Vec3] - vector to update the position with regards to the map borders
return function(WindDataX, WindDataZ, Position, Spacing, Size)

    local normalVector = Vec3(0,0,0)
    normalVector["x"] = WindDataZ*(-1)
    normalVector["z"] = WindDataX
    local startOfLine = Position + normalVector * (Size / 2) * Spacing * (-1)
    local skip = 0
    local isEven = false
    if (Size % 2 == 0) then
	isEven = true
    end
    local cat = 0

    if (isEven) then
        cat = (Size / 2)
    else 
        cat = ((Size + 1) / 2)
    end
    local postionArray = {}
    for i=1, Size do
        if (i == cat) then
            skip = 1
        end
    	postionArray[i] = Vec3(0,0,0)
	postionArray[i] = startOfLine +   normalVector * Spacing * (i - 1 + skip)
        --postionArray[i]["x"] = startOfLine["x"] + (i - 1 + skip) * normalVector * Spacing
    end

    return postionArray
end
