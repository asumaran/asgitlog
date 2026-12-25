#!/bin/sh
# Entry point for the "open" plugin action: opens the log pane (its placement
# comes from the [[panes]] entry in herdr-plugin.toml: an overlay, a temporary
# zoomed pane that gives focus and zoom back when it closes). Plugin commands
# are argv arrays with no shell expansion, so this wrapper exists to resolve
# HERDR_BIN_PATH at runtime.
#
# The pane is deliberately NOT opened with --cwd: herdr resolves the manifest's
# "./asgitlog" against the pane's working directory, so it has to stay the
# plugin root. The binary moves to the focused pane's directory itself, from
# the HERDR_PLUGIN_CONTEXT_JSON herdr hands to the pane (see enterPaneCwd).
set -eu
exec "${HERDR_BIN_PATH:-herdr}" plugin pane open --plugin asumaran.asgitlog --entrypoint log
