-- Register a rule for every listed monitor, connected or not — Hyprland
-- applies matching rules when a monitor is plugged in.
for _, m in ipairs(MONITORS) do
	hl.monitor(m)
end

-- Pin WORKSPACES_PER_MONITOR workspaces to each monitor, numbered in order
-- (1-3 to the first, 4-6 to the second). The first workspace of each monitor
-- is its default; all are persistent.
local ws = 1
for _, m in ipairs(MONITORS) do
	for i = 1, WORKSPACES_PER_MONITOR do
		hl.workspace_rule({ workspace = tostring(ws), monitor = m.output, default = i == 1, persistent = true })
		ws = ws + 1
	end
end
