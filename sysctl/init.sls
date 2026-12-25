#
# sysctl
#
{%- set roles = salt['pillar.get']('node:roles', []) %}

# Define command to reload sysctl settings here without dependencies
# and define inverse dependencies where useful (see sysctl.conf)
reload-sysctl:
  cmd.wait:
    - watch: []
    - name: /sbin/sysctl --system

# /etc/sysctl.conf isn't used anymore starting with Trixie
{% if grains['osrelease']|int < 13 %}
/etc/sysctl.conf:
  file.managed:
    - source:
      - salt://sysctl/sysctl.conf
    - watch_in:
      - cmd: reload-sysctl
{% endif %}


/etc/sysctl.d/global.conf:
  file.managed:
    - source: salt://sysctl/global.conf
    - watch_in:
      - cmd: reload-sysctl


/etc/sysctl.d/router.conf:
{% if 'router' in roles %}
  file.managed:
    - source: salt://sysctl/router.conf
    - watch_in:
      - cmd: reload-sysctl
{% else %}
  file.absent
{% endif %}
