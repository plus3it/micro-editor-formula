# -*- coding: utf-8 -*-
# vim: ft=sls

{%- if grains.kernel == "Windows" %}

include:
  - micro-editor.package.win_clean
{%- endif %}

Avoid being a null-router (package/clean) - Micro Editor:
  test.nop: []

{%- if grains.kernel != "Windows" %}

Unsupported Operating System (package/clean) - Micro Editor:
  test.show_notification:
    - text: This formula supports only Windows.
{%- endif %}
