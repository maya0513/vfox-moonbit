function PLUGIN:Available(_)
    local manifest_module = require("moonbit_manifest")
    local manifest = manifest_module.new()
    local latest = manifest:latest()
    local versions = {}
    local prerelease = manifest:prerelease()
    if prerelease ~= nil and manifest_module.core_is_newer(prerelease.version, latest.version) then
        versions[#versions + 1] = {
            version = prerelease.version,
            note = "prerelease",
        }
    end
    versions[#versions + 1] = {
        version = latest.version,
        note = "latest stable",
    }
    return versions
end
