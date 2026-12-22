local gallery = swayimg.gallery
local viewer = swayimg.viewer
local slideshow = swayimg.slideshow
local imagelist = swayimg.imagelist

-- Image list
imagelist.recursive = true

-- Gallery appearance
gallery.text = {
    topleft = {},
    bottomright = { "{path}" },
}

-- Gallery navigation
gallery.on_key("h", function() gallery.select("left") end)
gallery.on_key("j", function() gallery.select("down") end)
gallery.on_key("k", function() gallery.select("up") end)
gallery.on_key("l", function() gallery.select("right") end)

gallery.on_key("g", function() gallery.select("first") end)
gallery.on_key("Shift-g", function() gallery.select("last") end)

gallery.on_key("Ctrl-u", function() gallery.select("pgup") end)
gallery.on_key("Ctrl-d", function() gallery.select("pgdown") end)

-- Viewer navigation
viewer.on_key("h", function() viewer.open("prev") end)
viewer.on_key("j", function() viewer.open("next") end)
viewer.on_key("k", function() viewer.open("prev") end)
viewer.on_key("l", function() viewer.open("next") end)
viewer.on_key("Left", function() viewer.open("prev") end)
viewer.on_key("Right", function() viewer.open("next") end)
viewer.on_key("Up", function() viewer.open("prev") end)
viewer.on_key("Down", function() viewer.open("next") end)

-- Back to gallery
local function back_to_gallery()
    swayimg.mode = "gallery"
end

viewer.on_key("q", back_to_gallery)
viewer.on_key("escape", back_to_gallery)
slideshow.on_key("q", back_to_gallery)
slideshow.on_key("escape", back_to_gallery)

-- Scroll to zoom
viewer.on_scroll(function(_, _, vertical)
    if vertical ~= 0 then
        local mouse = swayimg.get_mouse_pos()
        local scale = viewer.scale * math.exp(-vertical * 0.1)
        viewer.set_abs_scale(scale, mouse.x, mouse.y)
    end
end)

-- Quit
gallery.on_key("q", function() swayimg.exit() end)
gallery.on_key("escape", function() end)

-- Video formats
local video_extensions = {
    mp4 = true,
    mkv = true,
    avi = true,
    mov = true,
    webm = true,
    m4v = true,
    mpg = true,
    mpeg = true,
    wmv = true,
    mts = true,
    m2ts = true,
    ["3gp"] = true,
}

local function is_video(path)
    local ext = path:lower():match("%.([^%.]+)$")
    return video_extensions[ext] == true
end

-- Open videos in MPV and images in Swayimg
gallery.on_key("Return", function()
    local image = gallery.get_image()
    if not image then return end

    if is_video(image.path) then
        local path = "'" .. image.path:gsub("'", "'\\''") .. "'"
        os.execute("mpv --fullscreen -- " .. path .. " >/dev/null 2>&1 &")
    else
        swayimg.mode = "viewer"
    end
end)

-- Media filtering
local current_filter = "all"
local all_files = {}

local function toggle_filter(mode)
    if current_filter == "all" then
        all_files = {}

        for _, entry in pairs(imagelist.get()) do
            table.insert(all_files, entry.path)
        end
    end

    local target = current_filter == mode and "all" or mode
    local show, hide = {}, {}

    for _, path in ipairs(all_files) do
        local video = is_video(path)

        if target == "all"
            or (target == "video" and video)
            or (target == "image" and not video) then
            table.insert(show, path)
        else
            table.insert(hide, path)
        end
    end

    if #show == 0 then
        swayimg.text.status = "No matching files"
        return
    end

    local adjacent = imagelist.adjacent
    imagelist.adjacent = false

    imagelist.add(show)

    if #hide > 0 then
        imagelist.remove(hide)
    end

    imagelist.adjacent = adjacent
    current_filter = target

    gallery.select("first")
    swayimg.text.status = "Filter: " .. current_filter
end

gallery.on_key("i", function() toggle_filter("image") end)
gallery.on_key("v", function() toggle_filter("video") end)
