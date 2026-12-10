{{/*
Expand the name of the chart.
*/}}
{{- define "n8n.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "n8n.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "n8n.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "n8n.labels" -}}
helm.sh/chart: {{ include "n8n.chart" . }}
{{ include "n8n.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- with .Values.global.labels }}
{{ toYaml . }}
{{- end }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "n8n.selectorLabels" -}}
app.kubernetes.io/name: {{ include "n8n.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Path split between the main and the webhook Service, shared by the Ingress and the HTTPRoutes so the two cannot drift apart.
splitTriggers lists the trigger paths even without a webhook deployment, so the HTTPRoutes can give them their own route.
*/}}
{{- define "n8n.routePaths" -}}
{{- $v := .context.Values -}}
{{- $base := trimSuffix "/" .base -}}
{{- $hook := "main" -}}
{{- if $v.webhook.enabled -}}
{{- $hook = "webhook" -}}
{{- end -}}
{{- $paths := list (dict "path" .base "pathType" .pathType "route" "ui" "service" "main") -}}
{{- if or $v.webhook.enabled .splitTriggers -}}
{{- $paths = append $paths (dict "path" (printf "%s/webhook/" $base) "pathType" .pathType "route" "webhooks" "service" $hook) -}}
{{- /* Manual test executions run in the main process. */ -}}
{{- $paths = append $paths (dict "path" (printf "%s/webhook-test/" $base) "pathType" .pathType "route" "ui" "service" "main" "testWebhook" true) -}}
{{- $paths = append $paths (dict "path" (printf "%s/webhook-waiting/" $base) "pathType" .pathType "route" "webhooks" "service" $hook) -}}
{{- $paths = append $paths (dict "path" (printf "%s/form/" $base) "pathType" .pathType "route" "webhooks" "service" $hook) -}}
{{- /* Waiting forms run with the live webhooks; main does not serve them when its production webhooks are off. */ -}}
{{- $paths = append $paths (dict "path" (printf "%s/form-waiting/" $base) "pathType" .pathType "route" "webhooks" "service" $hook) -}}
{{- end -}}
{{- if $v.webhook.mcp.enabled -}}
{{- $paths = append $paths (dict "path" (printf "%s/mcp/" $base) "pathType" "Prefix" "route" "webhooks" "service" $hook) -}}
{{- $paths = append $paths (dict "path" (printf "%s/mcp-test/" $base) "pathType" "Prefix" "route" "ui" "service" "main") -}}
{{- range $v.webhook.mcp.ingress.paths -}}
{{- $paths = append $paths (dict "path" . "pathType" ($v.webhook.mcp.ingress.pathType | default "Prefix") "route" "ui" "service" "main") -}}
{{- end -}}
{{- end -}}
{{- toYaml $paths -}}
{{- end }}


{{/*
HTTPRoutes to render, in order. A route renders unless its `enabled` is false; mcpServer and testTriggers are opt-in.
*/}}
{{- define "n8n.httpRouteNames" -}}
{{- $names := list -}}
{{- range $name := list "ui" "webhooks" "push" "mcpServer" "testTriggers" -}}
{{- $cfg := get $.Values.httpRoute $name | default dict -}}
{{- $enabled := not (has $name (list "mcpServer" "testTriggers")) -}}
{{- if kindIs "bool" $cfg.enabled -}}
{{- $enabled = $cfg.enabled -}}
{{- end -}}
{{- if $enabled -}}
{{- $names = append $names $name -}}
{{- end -}}
{{- end -}}
{{- toYaml $names -}}
{{- end }}

{{/*
Instance MCP server and the OAuth endpoints its clients call without a browser.
The browser steps (/mcp-oauth/authorize, consent, sign-in) stay on the ui route.
*/}}
{{- define "n8n.mcpServerRoutePaths" -}}
{{- $paths := list -}}
{{- range .Values.webhook.mcp.ingress.paths -}}
{{- $paths = append $paths (dict "path" . "service" "main") -}}
{{- end -}}
{{- range $base := list "/mcp-oauth" "/oauth" -}}
{{- range $endpoint := list "register" "token" "revoke" -}}
{{- $paths = append $paths (dict "path" (printf "%s/%s" $base $endpoint) "type" "Exact" "service" "main") -}}
{{- end -}}
{{- end -}}
{{- /* jwks_uri of the OAuth metadata. */ -}}
{{- $paths = append $paths (dict "path" "/rest/.well-known/jwks.json" "type" "Exact" "service" "main") -}}
{{- $paths = append $paths (dict "path" "/.well-known/oauth-authorization-server" "service" "main") -}}
{{- $paths = append $paths (dict "path" "/.well-known/oauth-protected-resource" "service" "main") -}}
{{- toYaml $paths -}}
{{- end }}

{{/*
Manual test runs, which main serves: webhooks, forms and MCP triggers.
*/}}
{{- define "n8n.testTriggerRoutePaths" -}}
{{- $paths := list -}}
{{- range $endpoint := list "webhook-test" "form-test" "mcp-test" -}}
{{- $paths = append $paths (dict "path" (printf "/%s/" $endpoint) "service" "main") -}}
{{- end -}}
{{- toYaml $paths -}}
{{- end }}

{{/* Create the name of the service account to use */}}
{{- define "n8n.serviceAccountName" -}}
{{- if .Values.main.serviceAccount.create }}
{{- default (default (include "n8n.fullname" .) .Values.global.serviceAccount.name) .Values.main.serviceAccount.name }}
{{- else }}
{{- default (default "default" .Values.global.serviceAccount.name) .Values.main.serviceAccount.name }}
{{- end }}
{{- end }}

{{/* Render volume source for a persistence block */}}
{{- define "n8n.persistenceVolume" -}}
{{- $persistence := .persistence -}}
{{- if or (not $persistence.enabled) (eq $persistence.type "emptyDir") -}}
emptyDir: {}
{{- else if and $persistence.enabled $persistence.existingClaim -}}
persistentVolumeClaim:
  claimName: {{ $persistence.existingClaim }}
{{- else if and $persistence.enabled (eq $persistence.type "dynamic") -}}
persistentVolumeClaim:
  claimName: {{ .claimName }}
{{- end }}
{{- end }}

{{/* Resolve image from component, global and chart values */}}
{{- define "n8n.image" -}}
{{- $ctx := .context -}}
{{- $component := default (dict) .component -}}
{{- $componentImage := default (dict) $component.image -}}
{{- $repo := coalesce $componentImage.repository $ctx.Values.global.image.repository $ctx.Values.image.repository -}}
{{- $tag := coalesce $componentImage.tag $ctx.Values.global.image.tag $ctx.Values.image.tag $ctx.Chart.AppVersion -}}
{{- printf "%s:%s" $repo $tag -}}
{{- end }}

{{/* Resolve imagePullPolicy from component, global and chart values */}}
{{- define "n8n.imagePullPolicy" -}}
{{- $ctx := .context -}}
{{- $component := default (dict) .component -}}
{{- $componentImage := default (dict) $component.image -}}
{{- coalesce $componentImage.pullPolicy $ctx.Values.global.image.pullPolicy $ctx.Values.image.pullPolicy "IfNotPresent" -}}
{{- end }}

{{/* Resolve task runner image from component runner and global runner values */}}
{{- define "n8n.runnerImage" -}}
{{- $ctx := .context -}}
{{- $componentRunner := default (dict) .componentRunner -}}
{{- $componentImage := default (dict) $componentRunner.image -}}
{{- $repo := coalesce $componentImage.repository $ctx.Values.runners.image.repository -}}
{{- $tag := coalesce $componentImage.tag $ctx.Values.runners.image.tag $ctx.Chart.AppVersion -}}
{{- printf "%s:%s" $repo $tag -}}
{{- end }}

{{/* Resolve task runner imagePullPolicy from component runner and global runner values */}}
{{- define "n8n.runnerImagePullPolicy" -}}
{{- $ctx := .context -}}
{{- $componentRunner := default (dict) .componentRunner -}}
{{- $componentImage := default (dict) $componentRunner.image -}}
{{- coalesce $componentImage.pullPolicy $ctx.Values.runners.image.pullPolicy "IfNotPresent" -}}
{{- end }}


{{/* Create environment variables from yaml tree */}}
{{- define "toEnvVars" -}}
    {{- $prefix := "" }}
    {{- if .prefix }}
        {{- $prefix = printf "%s_" .prefix }}
    {{- end }}
    {{- range $key, $value := .values }}
        {{- if kindIs "map" $value -}}
            {{- dict "values" $value "prefix" (printf "%s%s" $prefix ($key | upper)) "isSecret" $.isSecret | include "toEnvVars" -}}
        {{- else -}}
            {{- if $.isSecret -}}
{{ $prefix }}{{ $key | upper }}: {{ $value | toString | b64enc }}{{ "\n" }}
            {{- else -}}
{{ $prefix }}{{ $key | upper }}: {{ $value | toString | quote }}{{ "\n" }}
            {{- end -}}
        {{- end -}}
    {{- end -}}
{{- end }}


{{/* Validate Valkey/Redis configuration when webhooks are enabled*/}}
{{- define "n8n.validateValkey" -}}
{{- $envVars := fromYaml (include "toEnvVars" (dict "values" .Values.main.config "prefix" "")) -}}
{{- if and .Values.webhook.enabled (not $envVars.QUEUE_BULL_REDIS_HOST) -}}
{{- fail "Webhook processes rely on Valkey. Please set a Redis/Valkey host when webhook.enabled=true" -}}
{{- end -}}
{{- end -}}

{{/* Render merged extraEnv. Supports list (preferred) and map (backward-compatible). */}}
{{- define "n8n.renderMergedExtraEnv" -}}
{{- $global := default (list) .global -}}
{{- $component := default (list) .component -}}
{{- $ctx := .context -}}

{{- if or (kindIs "map" $global) (kindIs "map" $component) -}}
  {{- $gMap := dict -}}
  {{- $cMap := dict -}}

  {{- if kindIs "map" $global -}}
    {{- $gMap = $global -}}
  {{- else if not (and (kindIs "slice" $global) (eq (len $global) 0)) -}}
    {{- fail "global.extraEnv must be a map or a list" -}}
  {{- end -}}

  {{- if kindIs "map" $component -}}
    {{- $cMap = $component -}}
  {{- else if not (and (kindIs "slice" $component) (eq (len $component) 0)) -}}
    {{- fail "component extraEnv must be a map or a list" -}}
  {{- end -}}

  {{- $merged := mergeOverwrite (deepCopy $gMap) $cMap -}}
  {{- range $name, $value := $merged }}
- name: {{ $name }}
    {{- if kindIs "map" $value }}
  {{- toYaml $value | nindent 2 }}
    {{- else }}
  value: {{ $value | toString | quote }}
    {{- end }}
  {{- end -}}
{{- else -}}
  {{- if not (kindIs "slice" $global) -}}
    {{- fail "global.extraEnv must be a list (preferred) or map (legacy)" -}}
  {{- end -}}
  {{- if not (kindIs "slice" $component) -}}
    {{- fail "component extraEnv must be a list (preferred) or map (legacy)" -}}
  {{- end -}}
  {{- $mergedByName := dict -}}
  {{- $orderedNames := list -}}
  {{- range $entry := concat $global $component -}}
    {{- if not (kindIs "map" $entry) -}}
      {{- fail "extraEnv list entries must be Kubernetes EnvVar objects with a `name` field" -}}
    {{- end -}}
    {{- if not (hasKey $entry "name") -}}
      {{- fail "extraEnv list entries must include `name`" -}}
    {{- end -}}
    {{- $name := get $entry "name" | toString -}}
    {{- if not (hasKey $mergedByName $name) -}}
      {{- $orderedNames = append $orderedNames $name -}}
    {{- end -}}
    {{- $_ := set $mergedByName $name $entry -}}
  {{- end -}}

  {{- $merged := list -}}
  {{- range $name := $orderedNames -}}
    {{- $merged = append $merged (get $mergedByName $name) -}}
  {{- end -}}

  {{- if gt (len $merged) 0 -}}
{{ tpl (toYaml $merged) $ctx }}
  {{- end -}}
{{- end -}}
{{- end -}}
