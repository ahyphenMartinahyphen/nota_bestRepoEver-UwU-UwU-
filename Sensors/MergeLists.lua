local sensorInfo = {
	name = "MergeLists",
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
return function(List1,List1Size,List2,List2Size)

    local List3 = {}
    for i=1, List1Size do
	List3[i] = List1[i]
    end
    local tmp = 1
    for j=1+List1Size, List2Size+List1Size  do
	List3[j] = List2[tmp]
	tmp = tmp +1
    end
    return List3
end
