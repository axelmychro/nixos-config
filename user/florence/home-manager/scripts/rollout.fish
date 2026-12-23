function rollout
    type tmux >/dev/null || exit

    ###########
    # Rollout #
    ###########

    #********#
    # Legend #
    #********#

    # - -c: change directory
    # - -d: detach
    # - -h: horizontal split
    # - -t: target
    # - C-m: return or enter

    #***********#
    # Execution #
    #***********#

    set SESSION main

    # Window 0: Dashboard
    # ===================

    # - 0.0: wiremix (top-left)

    tmux new-session -c ~ -d -s $SESSION -n dashboard wiremix

    # - 0.1: btop (bottom)

    tmux split-window -d -v -t $SESSION:0 btop

    # - 0.2: cmus (top-right)

    tmux split-window -d -h -t $SESSION:0 cmus
    #tmux send-keys (autostart potential)

    # Window 1: NixOS Config
    # ======================

    tmux new-window -c ~/.local/src/nixos-config/ -n 'nixos!' -t $SESSION:1

    # Window 2: Projects
    # ======================

    tmux new-window -c ~/Projects/ -n projects -t $SESSION:2
    exec tmux attach -t $SESSION
end
