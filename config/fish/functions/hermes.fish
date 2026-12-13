function hermes --description 'Automatically run npx 9router when running Hermes'
    set -l router_pid ""

    # Only start npx 9router if port 20128 is not open
    if not curl -s http://localhost:20128/v1/models >/dev/null 2>&1
        env NODE_OPTIONS="--max-old-space-size=128" npx --yes 9router --no-browser >/dev/null 2>&1 &
        set router_pid $last_pid

        #Wait for9router to start and listen on port 20198
        for i in (seq 1 30)
            if curl -s http://localhost:20128/v1/models >/dev/null 2>&1
                break
            end
            sleep 0.5
        end
    end

    # Run the original hermes command with all passes arguments
    command hermes $argv
    set -l exit_status $status

    # Turn off 9router (and its child processes) when exiting Hermes
    if test -n "$router_pid"
        pkill -TERM -P $router_pid 2>/dev/null
        kill -TERM $router_pid 2>/dev/null
        pkill -TERM -f 9router 2>/dev/null
    end

    return $exit_status
end
