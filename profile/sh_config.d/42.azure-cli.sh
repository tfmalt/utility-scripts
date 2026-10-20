# -*- sh -*-
# shellcheck shell=bash
# Configure shell completion for the Azure CLI when its package installed it.

if ! envstatus_tool_disabled "az"; then
    if ! command -v az >/dev/null 2>&1; then
        case "$(setuptype)" in
            macbook)
                status_warn "az" "not found; install with: brew install azure-cli"
                ;;
            windows)
                status_warn "az" "not found; install with: winget install --id Microsoft.AzureCLI"
                ;;
            *)
                status_warn "az" "not found; see https://learn.microsoft.com/cli/azure/install-azure-cli"
                ;;
        esac
    else
        azure_cli_brew_prefix="${HOMEBREW_PREFIX:-}"
        if [ -z "$azure_cli_brew_prefix" ] && command -v brew >/dev/null 2>&1; then
            azure_cli_brew_prefix="$(brew --prefix 2>/dev/null)"
        fi

        azure_cli_zsh_completion=""
        for azure_cli_candidate in \
            "${azure_cli_brew_prefix:+$azure_cli_brew_prefix/share/zsh/site-functions/_az}" \
            /opt/homebrew/share/zsh/site-functions/_az \
            /usr/local/share/zsh/site-functions/_az \
            /home/linuxbrew/.linuxbrew/share/zsh/site-functions/_az \
            /usr/share/zsh/vendor-completions/_az \
            /usr/share/zsh/site-functions/_az; do
            if [ -r "$azure_cli_candidate" ]; then
                azure_cli_zsh_completion="$azure_cli_candidate"
                break
            fi
        done

        azure_cli_bash_completion=""
        for azure_cli_candidate in \
            "${azure_cli_brew_prefix:+$azure_cli_brew_prefix/etc/bash_completion.d/az}" \
            /opt/homebrew/etc/bash_completion.d/az \
            /usr/local/etc/bash_completion.d/az \
            /home/linuxbrew/.linuxbrew/etc/bash_completion.d/az \
            /etc/bash_completion.d/az \
            /etc/bash_completion.d/azure-cli \
            /usr/share/bash-completion/completions/az \
            /usr/share/bash-completion/completions/azure-cli; do
            if [ -r "$azure_cli_candidate" ]; then
                azure_cli_bash_completion="$azure_cli_candidate"
                break
            fi
        done

        if [ -n "${ZSH_VERSION:-}" ]; then
            if [ -n "$azure_cli_zsh_completion" ]; then
                azure_cli_completion_dir="${azure_cli_zsh_completion%/*}"
                fpath=("$azure_cli_completion_dir" "${fpath[@]}")

                if ! type compdef >/dev/null 2>&1; then
                    autoload -Uz compinit
                    compinit -i
                fi

                autoload -Uz _az
                compdef _az az
            elif [ -n "$azure_cli_bash_completion" ]; then
                if ! type compdef >/dev/null 2>&1; then
                    autoload -Uz compinit
                    compinit -i
                fi

                autoload -U +X bashcompinit
                bashcompinit
                # shellcheck disable=SC1090
                source "$azure_cli_bash_completion"
            else
                status_warn "az" "completion file not found; see https://learn.microsoft.com/cli/azure/install-azure-cli"
            fi
        elif [ -n "${BASH_VERSION:-}" ]; then
            if [ -n "$azure_cli_bash_completion" ]; then
                # shellcheck disable=SC1090
                source "$azure_cli_bash_completion"
            else
                status_warn "az" "completion file not found; see https://learn.microsoft.com/cli/azure/install-azure-cli"
            fi
        else
            status_warn "az" "completion setup supports Bash and Zsh only"
        fi

        unset azure_cli_bash_completion \
            azure_cli_brew_prefix \
            azure_cli_candidate \
            azure_cli_completion_dir \
            azure_cli_zsh_completion
    fi
fi
