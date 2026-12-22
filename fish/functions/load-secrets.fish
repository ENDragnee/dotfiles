function load_secrets
    if test -f "$HOME/.config/fish/conf.d/secrets.yaml"
      # One line instead of sops's full error on machines whose key is not a recipient.
      set -l json (sops -d --output-type json "$HOME/.config/fish/conf.d/secrets.yaml" 2>/dev/null | string collect)
      if test -z "$json"
        echo "load_secrets: cannot decrypt secrets.yaml (is this machine's age key in .sops.yaml?)" >&2
        return 1
      end
      printf '%s\n' "$json" | jq -r 'to_entries | .[] | "set -gx \(.key) \(.value)"'| source
    else
      echo "Secrets file not found: $HOME/.config/fish/conf.d/secrets.yaml"
    end
end
  
