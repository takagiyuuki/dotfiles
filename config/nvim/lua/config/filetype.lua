-- Treat YAML under an ansible.cfg project as yaml.ansible (only known Ansible paths).
local ansible_subpaths = {
  '^playbooks/',
  '^roles/[^/]+/tasks/',
  '^roles/[^/]+/handlers/',
  '^roles/[^/]+/vars/',
  '^roles/[^/]+/defaults/',
  '^inventory/',
  '^group_vars/',
  '^host_vars/',
  '^site%.ya?ml$',
}

local function detect_ansible(path)
  local root = vim.fs.root(path, 'ansible.cfg')
  if not root then
    return
  end
  local rel = vim.fs.relpath(root, path)
  if not rel then
    return
  end
  for _, pat in ipairs(ansible_subpaths) do
    if rel:match(pat) then
      return 'yaml.ansible'
    end
  end
end

vim.filetype.add({ pattern = { ['.*%.ya?ml'] = detect_ansible } })
