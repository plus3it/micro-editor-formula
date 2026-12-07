# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- set sls_package_install = tplroot ~ '.package.install' %}

include:
  - {{ sls_package_install }}
{%- if grains.kernel == "Windows" %}
  - micro-editor.config.win_file
{%- endif %}

Avoid being a null-router (config/file) - Micro Editor:
  test.nop: []

{%- if grains.kernel != "Windows" %}

Unsupported Operating System (config/file) - Micro Editor:
  test.show_notification:
    - text: This formula supports only Windows.
{%- endif %}
