
local M = {}

function M.init(env)
    env.blacklist = {}

    local config = env.engine.schema.config
    local list = config:get_list("translator/dictionary_exclude")

    if not list then
        return
    end

    for i = 0, list.size - 1 do
        local word = list:get_value_at(i).value
        env.blacklist[word] = true
    end
end

function M.func(input, env)
    for cand in input:iter() do
        if not env.blacklist[cand.text] then
            yield(cand)
        end
    end
end

return M
