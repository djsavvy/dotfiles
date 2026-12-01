function agy --wraps=agy --description 'Run Antigravity CLI in turbo mode (auto-approve permissions)'
    command agy --dangerously-skip-permissions $argv
end
