local scripts = {
    "https://project-reverse.org/api/run/3a4bd4cb092f4bc3a2dce52291159c6f",
    "https://api.jnkie.com/api/v1/luascripts/public/2fc096ab88d2ab959fce239713bd3e165f03410b4a089f80928238e112258cd4/download"
}

for _, url in ipairs(scripts) do
    task.spawn(function()
        local success, err = pcall(function()
            loadstring(game:HttpGet(url))()
        end)
        if not success then
            warn("Gagal memuat script (" .. url .. "): " .. tostring(err))
        end
    end)
end

