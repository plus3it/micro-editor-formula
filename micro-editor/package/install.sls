# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- from tplroot ~ "/map.jinja" import mapdata as micro_editor with context %}

{%- if grains.kernel == "Windows" %}

include:
  - micro-editor.package.win_install
{%- endif %}

Avoid being a null-router (package/install) - Micro Editor:
  test.nop: []

{%- if grains.kernel != "Windows" %}

Unsupported Operating System (package/install) - Micro Editor:
  test.show_notification:
    - text: This formula supports only Windows.
{%- endif %}
