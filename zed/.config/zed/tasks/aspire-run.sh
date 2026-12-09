#!/bin/bash
# Prompt for a launch profile and run the AppHost with it (empty = default profile).
read -rp "launch profile: " profile
if [ -n "$profile" ]; then
	exec aspire run --launch-profile "$profile"
fi
exec aspire run
