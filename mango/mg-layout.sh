#!/bin/sh

mmsg get monitor eDP-1 | jq -r '.active_tags[0] as $active |
  .tags[] | select(.index == $active) | .layout'
