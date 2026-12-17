local function fetchScript(url)
    -- Coba gunakan game:HttpGet standar terlebih dahulu
    local ok, res = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and res and res ~= "" then
        return res
    end

    -- Cadangan menggunakan request() bawaan executor (sering dibutuhkan di Mobile/Delta)
    local req = (syn and syn.request) or (http and http.request) or http_request or request
    if req then
        local reqOk, response = pcall(function()
            return req({ Url = url, Method = "GET" })
        end)
        if reqOk and response and response.Body then
            return response.Body
        end
    end
    return nil
end

local scripts = {
    "https://project-reverse.org/api/run/3a4bd4cb092f4bc3a2dce52291159c6f",
    "https://api.jnkie.com/api/v1/luascripts/public/2fc096ab88d2ab959fce239713bd3e165f03410b4a089f80928238e112258cd4/download"
}

for i, url in ipairs(scripts) do
    task.spawn(function()
        local source = fetchScript(url)
        if not source then
            warn("[Delta Debug] Gagal mengambil konten dari URL #" .. i)
            return
        end

        local func, compileErr = loadstring(source)
        if not func then
            warn("[Delta Debug] Gagal compile script #" .. i .. ": " .. tostring(compileErr))
            return
        end

        local runOk, runErr = pcall(func)
        if not runOk then
            warn("[Delta Debug] Error saat menjalankan script #" .. i .. ": " .. tostring(runErr))
        end
    end)
    
    -- Beri jeda 1.5 detik agar UI atau hook di mobile tidak bertabrakan
    task.wait(1.5)
end

