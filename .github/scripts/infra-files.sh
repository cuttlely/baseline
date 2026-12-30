# Source from Bash on the Linux runner. Keep file names out of workflow outputs.
declare -A tf_roots=()
dockerfiles=()
compose_files=()
charts=()
manifests=()

while IFS= read -r -d '' file; do
  case "${file##*/}" in
    *.tf|*.tf.json) tf_roots["$(dirname "$file")"]=1 ;;
    Dockerfile|Dockerfile.*) dockerfiles+=("$file") ;;
    compose.yml|compose.yaml|docker-compose.yml|docker-compose.yaml)
      compose_files+=("$file") ;;
    Chart.yaml) charts+=("$(dirname "$file")") ;;
    *.yml|*.yaml)
      if [[ "/$file" != */templates/* && "$file" != .github/* ]] &&
         grep -q '^apiVersion:' "$file" && grep -q '^kind:' "$file"; then
        manifests+=("./$file")
      fi ;;
  esac
done < <(git ls-files -z)
