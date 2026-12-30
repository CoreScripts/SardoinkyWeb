local var_0_0 = {}
local var_0_1

local function var_0_2()
	if not var_0_1 then
		var_0_1 = love.graphics.newShader("assets/shaders/alpha_mask.glsl")
	end

	return var_0_1
end

var_0_0.alphaMaskShader = var_0_2
var_0_0.shaderWarmers = {
	var_0_2
}

local var_0_3

function var_0_0.getPerspMesh()
	if not var_0_3 then
		var_0_3 = love.graphics.newMesh({
			{
				"VertexPosition",
				"float",
				2
			},
			{
				"VertexTexCoord",
				"float",
				2
			}
		}, 4, "fan")
	end

	return var_0_3
end

local var_0_4 = {
	{
		0,
		0,
		0,
		0
	},
	{
		0,
		0,
		1,
		0
	},
	{
		0,
		0,
		1,
		1
	},
	{
		0,
		0,
		0,
		1
	}
}

local function var_0_5(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4, arg_3_5, arg_3_6)
	local var_3_0 = arg_3_0 * arg_3_4
	local var_3_1 = arg_3_0 * arg_3_5
	local var_3_2 = arg_3_1 * arg_3_2 - var_3_1 * arg_3_3
	local var_3_3 = arg_3_1 * arg_3_3 + var_3_1 * arg_3_2
	local var_3_4 = arg_3_6 / math.max(arg_3_6 * 0.3, arg_3_6 - var_3_3)

	return var_3_0 * var_3_4, var_3_2 * var_3_4
end

function var_0_0.perspFrame(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4)
	local var_4_0 = math.rad(15)
	local var_4_1 = -arg_4_3 * arg_4_4 * var_4_0
	local var_4_2 = -arg_4_2 * arg_4_4 * var_4_0
	local var_4_3 = math.max(arg_4_0:getWidth(), arg_4_0:getHeight()) * arg_4_1 / 2 * 5

	return math.cos(var_4_1), math.sin(var_4_1), math.cos(var_4_2), math.sin(var_4_2), var_4_3
end

var_0_0.project = var_0_5

function var_0_0.setPerspVertices(arg_5_0, arg_5_1, arg_5_2, arg_5_3, arg_5_4, arg_5_5)
	local var_5_0 = arg_5_1:getWidth() * arg_5_2 / 2
	local var_5_1 = arg_5_1:getHeight() * arg_5_2 / 2
	local var_5_2, var_5_3, var_5_4, var_5_5, var_5_6 = var_0_0.perspFrame(arg_5_1, arg_5_2, arg_5_3, arg_5_4, arg_5_5)
	local var_5_7 = var_0_4

	var_5_7[1][1], var_5_7[1][2] = var_0_5(-var_5_0, -var_5_1, var_5_2, var_5_3, var_5_4, var_5_5, var_5_6)
	var_5_7[2][1], var_5_7[2][2] = var_0_5(var_5_0, -var_5_1, var_5_2, var_5_3, var_5_4, var_5_5, var_5_6)
	var_5_7[3][1], var_5_7[3][2] = var_0_5(var_5_0, var_5_1, var_5_2, var_5_3, var_5_4, var_5_5, var_5_6)
	var_5_7[4][1], var_5_7[4][2] = var_0_5(-var_5_0, var_5_1, var_5_2, var_5_3, var_5_4, var_5_5, var_5_6)

	arg_5_0:setVertices(var_5_7)
	arg_5_0:setTexture(arg_5_1)
end

function var_0_0.perspPoint(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4, arg_6_5, arg_6_6)
	local var_6_0 = arg_6_0:getWidth() * arg_6_1 / 2
	local var_6_1 = arg_6_0:getHeight() * arg_6_1 / 2
	local var_6_2, var_6_3, var_6_4, var_6_5, var_6_6 = var_0_0.perspFrame(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4)
	local var_6_7, var_6_8 = var_0_5(-var_6_0, -var_6_1, var_6_2, var_6_3, var_6_4, var_6_5, var_6_6)
	local var_6_9, var_6_10 = var_0_5(var_6_0, var_6_1, var_6_2, var_6_3, var_6_4, var_6_5, var_6_6)
	local var_6_11 = (arg_6_5 + var_6_0) / (2 * var_6_0)
	local var_6_12 = (arg_6_6 + var_6_1) / (2 * var_6_1)

	if var_6_12 <= var_6_11 then
		local var_6_13, var_6_14 = var_0_5(var_6_0, -var_6_1, var_6_2, var_6_3, var_6_4, var_6_5, var_6_6)

		return var_6_7 + var_6_11 * (var_6_13 - var_6_7) + var_6_12 * (var_6_9 - var_6_13), var_6_8 + var_6_11 * (var_6_14 - var_6_8) + var_6_12 * (var_6_10 - var_6_14)
	end

	local var_6_15, var_6_16 = var_0_5(-var_6_0, var_6_1, var_6_2, var_6_3, var_6_4, var_6_5, var_6_6)

	return var_6_7 + var_6_11 * (var_6_9 - var_6_15) + var_6_12 * (var_6_15 - var_6_7), var_6_8 + var_6_11 * (var_6_10 - var_6_16) + var_6_12 * (var_6_16 - var_6_8)
end

function var_0_0.beginBake(arg_7_0, arg_7_1, arg_7_2)
	local var_7_0 = arg_7_0:getWidth()
	local var_7_1 = arg_7_0:getHeight()
	local var_7_2 = arg_7_1

	if not var_7_2 or var_7_2:getWidth() ~= var_7_0 or var_7_2:getHeight() ~= var_7_1 then
		if var_7_2 then
			var_7_2:release()
		end

		var_7_2 = love.graphics.newCanvas(var_7_0, var_7_1)
	end

	love.graphics.push("all")
	love.graphics.setCanvas({
		var_7_2,
		stencil = true
	})
	love.graphics.clear(0, 0, 0, 0)
	love.graphics.origin()
	love.graphics.setBlendMode("alpha", "alphamultiply")

	if arg_7_2 ~= false then
		love.graphics.stencil(function()
			love.graphics.setShader(var_0_2())
			love.graphics.setColor(1, 1, 1, 1)
			love.graphics.draw(arg_7_0, 0, 0)
			love.graphics.setShader()
		end, "replace", 1)
		love.graphics.setStencilTest("equal", 1)
	end

	return var_7_2, var_7_0, var_7_1
end

function var_0_0.endBake()
	love.graphics.setStencilTest()
	love.graphics.pop("all")
end

function var_0_0.drawCanvas(arg_10_0, arg_10_1, arg_10_2, arg_10_3, arg_10_4, arg_10_5, arg_10_6, arg_10_7)
	local var_10_0 = arg_10_2 * 0.96 / arg_10_1:getHeight()
	local var_10_1 = arg_10_0:getWidth()
	local var_10_2 = arg_10_0:getHeight()

	love.graphics.setBlendMode("alpha", "premultiplied")
	love.graphics.setColor(1, 1, 1, 1)

	local var_10_3 = arg_10_6 and require("fish").bentMesh(arg_10_6, arg_10_0, var_10_0, var_10_1 / 2, var_10_2 / 2, arg_10_3, arg_10_4, arg_10_5, arg_10_7)

	if var_10_3 then
		love.graphics.draw(var_10_3)
	elseif arg_10_3 and arg_10_3 > 0.001 then
		local var_10_4 = var_0_0.getPerspMesh()

		var_0_0.setPerspVertices(var_10_4, arg_10_0, var_10_0, arg_10_4 or 0, arg_10_5 or 0, arg_10_3)
		love.graphics.draw(var_10_4)
	else
		love.graphics.draw(arg_10_0, 0, 0, 0, var_10_0, var_10_0, var_10_1 / 2, var_10_2 / 2)
	end

	love.graphics.setBlendMode("alpha", "alphamultiply")
end

function var_0_0.contentFlip(arg_11_0)
	local var_11_0 = arg_11_0.flipSign or 1

	if arg_11_0.flipping then
		var_11_0 = (arg_11_0.flipSign or 1) * math.cos(arg_11_0.flipT * math.pi)
	end

	return var_11_0 >= 0 and 1 or -1
end

return var_0_0
