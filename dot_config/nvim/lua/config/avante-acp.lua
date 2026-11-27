local M = {}

function M.setup(codex_command)
  local client = require("avante.libs.acp_client")
  local load_session = client.load_session
  client.load_session = function(self, session_id, cwd, servers, callback, opts)
    return load_session(self, session_id, cwd, servers, function(result, err)
      -- Codex 的空会话可能未写入历史。把这一种错误交给 Avante 的会话重建流程。
      local details = err and type(err.data) == "table" and err.data.details
      if self.config.command == codex_command
        and type(details) == "string"
        and details:find("no rollout found for thread id", 1, true)
      then
        err = vim.tbl_extend("force", err, { kind = "session_not_found" })
      end
      callback(result, err)
    end, opts)
  end
end

return M
