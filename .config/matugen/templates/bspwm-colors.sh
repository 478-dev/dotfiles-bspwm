#!/bin/bash

PRIMARY="{{ colors.primary.default.hex }}"
PRIMARY_CONTAINER="{{ colors.primary_container.default.hex }}"
SECONDARY="{{ colors.secondary.default.hex }}"
TERTIARY="{{ colors.tertiary.default.hex }}"
SURFACE_CONTAINER_HIGHEST="{{ colors.surface_container_highest.default.hex }}"

bspc config normal_border_color "$SURFACE_CONTAINER_HIGHEST"
bspc config active_border_color "$SECONDARY"
bspc config focused_border_color "$PRIMARY"
bspc config presel_feedback_color "$TERTIARY"
