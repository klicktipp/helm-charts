# n8n

![Version: 1.20.1](https://img.shields.io/badge/Version-1.20.1-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 2.50.16](https://img.shields.io/badge/AppVersion-2.50.16-informational?style=flat-square)

Helm Chart for deploying n8n on Kubernetes, a fair-code workflow automation platform with native AI capabilities for technical teams. Easily automate tasks across different services.

**Homepage:** <https://github.com/klicktipp/helm-charts>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| vquie |  | <https://github.com/vquie> |

## Source Code

* <https://github.com/klicktipp/helm-charts>
* <https://github.com/n8n-io/n8n>
* <https://n8n.io/>

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://valkey.io/valkey-helm/ | valkey | 1.1.1 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| image | object | `{"pullPolicy":"IfNotPresent","repository":"n8nio/n8n","tag":""}` | Default image settings. `tag` defaults to chart `appVersion` when empty. |
| imagePullSecrets | list | `[]` | Image pull secrets for all workloads (legacy key; `global.imagePullSecrets` is preferred). |
| global.image | object | `{}` | Global image override for all workloads (main/worker/webhook). |
| global.imagePullSecrets | list | `[]` | Global image pull secrets used by all workloads. |
| global.labels | object | `{}` | Additional labels added to all rendered resources. |
| global.deploymentAnnotations | object | `{}` | Deployment metadata inherited by all workloads. |
| global.deploymentLabels | object | `{}` | Additional deployment labels inherited by all workloads. |
| global.podAnnotations | object | `{}` | Pod metadata inherited by all workloads. |
| global.podLabels | object | `{}` | Additional pod labels inherited by all workloads. |
| global.podSecurityContext | object | `{"fsGroup":1000,"runAsGroup":1000,"runAsNonRoot":true,"runAsUser":1000}` | Pod/container defaults inherited by all workloads. |
| global.securityContext | object | `{}` | Default container security context inherited by all workloads. |
| global.resources | object | `{}` | Default container resources inherited by all workloads. |
| global.nodeSelector | object | `{}` | Scheduling defaults inherited by all workloads. |
| global.tolerations | list | `[]` | Default pod tolerations inherited by all workloads. |
| global.affinity | object | `{}` | Default pod affinity inherited by all workloads. |
| global.extraEnv | list | `[]` | Global env vars merged into each component's `extraEnv`. Preferred format is a list of Kubernetes EnvVar objects. Map format is supported for backward compatibility. For list format, component entries override global entries by `name`. |
| global.envFromConfigMaps | list | `[]` | Global ConfigMaps loaded via `envFrom` for all workloads. Component lists are appended. |
| global.envFromSecrets | list | `[]` | Global Secrets loaded via `envFrom` for all workloads. Component lists are appended. |
| global.initContainers | list | `[]` | Global init containers appended to each workload. Component-specific init containers are appended after these entries. |
| global.serviceAccount.annotations | object | `{}` | Global annotations for the ServiceAccount. |
| global.serviceAccount.name | string | `""` | Global ServiceAccount name override. |
| global.persistence.annotations | object | `{}` | Global PVC defaults. Components can override these values. |
| global.persistence.accessModes | list | `["ReadWriteOnce"]` | Global PVC access modes. |
| global.persistence.size | string | `"1Gi"` | Global PVC size. |
| runners | object | `{"authToken":"","authTokenFrom":{"secretKeyRef":{"key":"","name":""}},"brokerListenAddress":"0.0.0.0","enabled":false,"extraEnv":[],"extraVolumeMounts":[],"extraVolumes":[],"image":{"pullPolicy":"IfNotPresent","repository":"n8nio/runners","tag":""},"mode":"external","port":5679,"resources":{},"securityContext":{}}` | Shared defaults for task runner sidecars. |
| runners.enabled | bool | `false` | Enable task runner sidecars globally. |
| runners.mode | string | `"external"` | Task runner mode for n8n (`external` required for sidecar runners). |
| runners.authToken | string | `""` | Shared auth token between n8n and task runner sidecars. |
| runners.authTokenFrom.secretKeyRef.name | string | `""` | Secret name containing the shared task runner auth token. |
| runners.authTokenFrom.secretKeyRef.key | string | `""` | Secret key containing the shared task runner auth token. |
| runners.port | int | `5679` | Broker port used by n8n inside the pod. |
| runners.brokerListenAddress | string | `"0.0.0.0"` | Broker listen address used by n8n inside the pod. |
| runners.image | object | `{"pullPolicy":"IfNotPresent","repository":"n8nio/runners","tag":""}` | Default task runner image settings. |
| runners.extraEnv | list | `[]` | Additional env vars for task runner sidecars. |
| runners.resources | object | `{}` | Resource defaults for task runner sidecars. |
| runners.securityContext | object | `{}` | Security context defaults for task runner sidecars. |
| runners.extraVolumes | list | `[]` | Extra volumes for runner sidecar pods. |
| runners.extraVolumeMounts | list | `[]` | Extra volume mounts for runner sidecar containers. |
| nameOverride | string | `nil` | Partially override generated resource names. |
| fullnameOverride | string | `nil` | Fully override generated resource names. |
| hostAliases | list | `[]` | Additional `/etc/hosts` entries for pods. |
| ingress.enabled | bool | `false` | Enable ingress resource. |
| ingress.annotations | object | `{}` | Ingress annotations. |
| ingress.className | string | `""` | Ingress class name (for example `nginx` or `traefik`). |
| ingress.hosts[0].host | string | `"workflow.example.com"` |  |
| ingress.hosts[0].paths[0].path | string | `"/"` |  |
| ingress.hosts[0].paths[0].pathType | string | `"Prefix"` | Ingress path type. |
| ingress.tls | list | `[]` | Ingress TLS entries. |
| httpRoute.enabled | bool | `false` | Render Gateway API HTTPRoutes `<fullname>-ui`, `<fullname>-webhooks`, `<fullname>-push` and, when enabled, `<fullname>-mcp-server` and `<fullname>-test-triggers`. Paths always start at `/`. |
| httpRoute.annotations | object | `{}` | HTTPRoute annotations. |
| httpRoute.labels | object | `{}` | Additional HTTPRoute labels. |
| httpRoute.parentRefs | list | `[]` | Gateways the routes attach to (`spec.parentRefs`). |
| httpRoute.hostnames | list | `[]` | Required when enabled, because a route without hostnames matches every host on the Gateway. |
| httpRoute.ui.enabled | bool | `true` | Render the editor and API route. |
| httpRoute.ui.redirect | object | `{}` | Gateway API `requestRedirect` for the editor and API route, instead of a backend. Example: send the editor to an internal hostname with `{hostname: n8n-internal.example.com, statusCode: 302}`. |
| httpRoute.ui.timeouts | object | `{}` | Rule timeouts of the editor and API route (`rules[].timeouts`). |
| httpRoute.ui.backendTrafficPolicy.enabled | bool | `false` | Render an Envoy Gateway BackendTrafficPolicy for this route. |
| httpRoute.ui.backendTrafficPolicy.spec | object | `{}` | Policy spec. The chart sets `targetRefs`. |
| httpRoute.webhooks.enabled | bool | `true` | Render the webhook, form and MCP trigger route. |
| httpRoute.webhooks.redirect | object | `{}` | Gateway API `requestRedirect` for the webhook, form and MCP trigger route, instead of a backend. |
| httpRoute.webhooks.timeouts | object | `{}` | Rule timeouts of the webhook, form and MCP route (`rules[].timeouts`). |
| httpRoute.webhooks.backendTrafficPolicy.enabled | bool | `false` | Render an Envoy Gateway BackendTrafficPolicy for this route. |
| httpRoute.webhooks.backendTrafficPolicy.spec | object | `{}` | Policy spec. The chart sets `targetRefs`. |
| httpRoute.push.enabled | bool | `true` | Render the `/rest/push` websocket route. |
| httpRoute.push.redirect | object | `{}` | Gateway API `requestRedirect` for the `/rest/push` route, instead of a backend. |
| httpRoute.push.timeouts | object | `{"request":"0s"}` | Rule timeouts of the `/rest/push` websocket route. `0s` keeps a request timeout from closing the websocket. |
| httpRoute.push.backendTrafficPolicy.enabled | bool | `false` | Render an Envoy Gateway BackendTrafficPolicy for this route. |
| httpRoute.push.backendTrafficPolicy.spec | object | `{}` | Policy spec. The chart sets `targetRefs`. Do not set `requestBuffer`: it turns off websocket upgrades. |
| httpRoute.mcpServer.enabled | bool | `false` | Render a route to main for the instance MCP server (`webhook.mcp.ingress.paths`) and the OAuth endpoints its clients call without a browser: `register`, `token` and `revoke` under `/mcp-oauth/` and `/oauth/`, the `/.well-known/oauth-*` metadata and `/rest/.well-known/jwks.json`. Use it when the `ui` route redirects or is off; the browser steps (`authorize`, consent, sign-in) and the bare `/mcp-server` path stay on the `ui` route. |
| httpRoute.mcpServer.redirect | object | `{}` | Gateway API `requestRedirect` for the MCP server route, instead of a backend. |
| httpRoute.mcpServer.timeouts | object | `{}` | Rule timeouts of the MCP server route (`rules[].timeouts`). |
| httpRoute.mcpServer.backendTrafficPolicy.enabled | bool | `false` | Render an Envoy Gateway BackendTrafficPolicy for this route. |
| httpRoute.mcpServer.backendTrafficPolicy.spec | object | `{}` | Policy spec. The chart sets `targetRefs`. |
| httpRoute.testTriggers.enabled | bool | `false` | Render a route to main for manual test runs: `/webhook-test/`, `/form-test/` and `/mcp-test/`. Use it to keep them reachable when the `ui` route redirects or is off. Their bare paths (`/webhook-test`, `/webhook-test/` …) stay on the `ui` route, because main answers them with the editor page. |
| httpRoute.testTriggers.redirect | object | `{}` | Gateway API `requestRedirect` for the test trigger route, instead of a backend. |
| httpRoute.testTriggers.timeouts | object | `{}` | Rule timeouts of the test trigger route (`rules[].timeouts`). |
| httpRoute.testTriggers.backendTrafficPolicy.enabled | bool | `false` | Render an Envoy Gateway BackendTrafficPolicy for this route. |
| httpRoute.testTriggers.backendTrafficPolicy.spec | object | `{}` | Policy spec. The chart sets `targetRefs`. |
| main.image | object | `{}` | Optional image override for main workload. Supports `repository`, `tag`, and `pullPolicy`. Falls back to `global.image` and then `image`. |
| main.config | object | `{}` | n8n config values converted to env vars in a ConfigMap. See: https://docs.n8n.io/hosting/configuration/environment-variables/ |
| main.secret | object | `{}` | n8n secret values converted to env vars in a Secret. |
| main.userFolder | string | `"/home/node"` | Main user data folder (`N8N_USER_FOLDER`) and mount path for main persistence volume. |
| main.runner.authToken | string | `""` | Optional auth token override for main runner/n8n pair. |
| main.runner.authTokenFrom.secretKeyRef.name | string | `""` | Secret name override for main runner auth token. |
| main.runner.authTokenFrom.secretKeyRef.key | string | `""` | Secret key override for main runner auth token. |
| main.runner.mode | string | `""` | Optional runner mode override for main deployment. |
| main.runner.port | string | `nil` | Optional broker port override for main deployment. |
| main.runner.brokerListenAddress | string | `""` | Optional broker listen address override for main deployment. |
| main.runner.brokerUri | string | `""` | Optional broker URI override for main task runner sidecar. Defaults to `http://127.0.0.1:<port>`. |
| main.runner.image | object | `{}` | Optional image override for main task runner sidecar. |
| main.runner.extraEnv | list | `[]` | Additional env vars for main task runner sidecar. |
| main.runner.resources | object | `{}` | Resource overrides for main task runner sidecar. |
| main.runner.securityContext | object | `{}` | Security context overrides for main task runner sidecar. |
| main.runner.extraVolumeMounts | list | `[]` | Additional volume mounts for main task runner sidecar. |
| main.runner.command | list | `[]` | Optional command override for main task runner sidecar. |
| main.runner.args | list | `[]` | Optional args override for main task runner sidecar. |
| main.extraEnv | list | `[]` | Additional env vars for the container. Preferred format is a list of Kubernetes EnvVar objects. Backward-compatible map format is also supported by templates. Merged with `global.extraEnv`; component entries override by `name`. |
| main.envFromConfigMaps | list | `[]` | Additional ConfigMaps loaded via `envFrom`. Merged with `global.envFromConfigMaps`. |
| main.envFromSecrets | list | `[]` | Additional Secrets loaded via `envFrom`. Merged with `global.envFromSecrets`. |
| main.persistence.enabled | bool | `false` | Enable persistent storage for the main workload. |
| main.persistence.type | string | `"emptyDir"` | Persistence type: `emptyDir`, `existing`, or `dynamic`. |
| main.extraVolumes | list | `[]` | Extra pod volumes for the main workload. |
| main.extraVolumeMounts | list | `[]` | Extra volume mounts for the main workload. |
| main.replicaCount | int | `1` | Number of main pods to run. |
| main.deploymentStrategy.type | string | `"Recreate"` | Deployment strategy type. |
| main.serviceAccount.create | bool | `true` | Create a ServiceAccount for main deployment. |
| main.serviceAccount.annotations | object | `{}` | ServiceAccount annotations for main deployment. |
| main.serviceAccount.name | string | `""` | Existing ServiceAccount name for main deployment. |
| main.deploymentAnnotations | object | `{}` | Deployment annotations for main deployment. |
| main.deploymentLabels | object | `{}` | Deployment labels for main deployment. |
| main.podAnnotations | object | `{}` | Pod annotations for main deployment. |
| main.podLabels | object | `{}` | Pod labels for main deployment. |
| main.podSecurityContext | object | `{}` | Set to `{}` to inherit from `global.podSecurityContext`. |
| main.securityContext | object | `{}` | Set to `{}` to inherit from `global.securityContext`. |
| main.lifecycle | object | `{}` | Container lifecycle hooks for main deployment. |
| main.command | list | `[]` | Override container command. |
| main.livenessProbe.httpGet.path | string | `"/healthz"` | HTTP path for liveness probe. |
| main.livenessProbe.httpGet.port | string | `"http"` | Port for liveness probe. |
| main.readinessProbe.httpGet.path | string | `"/healthz/readiness"` | HTTP path for readiness probe. |
| main.readinessProbe.httpGet.port | string | `"http"` | Port for readiness probe. |
| main.initContainers | list | `[]` | Init containers for main deployment. Appended after `global.initContainers`. |
| main.service.enabled | bool | `true` | Create service for main deployment. |
| main.service.annotations | object | `{}` | Service annotations for main deployment. |
| main.service.type | string | `"ClusterIP"` | Service type for main deployment. |
| main.service.port | int | `80` | Service port for main deployment. |
| main.resources | object | `{}` | Set to `{}` to inherit from `global.resources`. |
| main.autoscaling.enabled | bool | `false` | Enable HPA for main deployment. |
| main.autoscaling.minReplicas | int | `1` | Minimum replicas for HPA. |
| main.autoscaling.maxReplicas | int | `100` | Maximum replicas for HPA. |
| main.autoscaling.targetCPUUtilizationPercentage | int | `80` | Target average CPU utilization (percent). |
| main.nodeSelector | object | `{}` | Set to empty values to inherit from global scheduling settings. |
| main.tolerations | list | `[]` | Pod tolerations for main deployment. |
| main.affinity | object | `{}` | Pod affinity for main deployment. |
| main.terminationGracePeriodSeconds | int | `30` | Pod termination grace period in seconds for main deployment. |
| worker.enabled | bool | `false` | Enable worker deployment. |
| worker.image | object | `{}` | Optional image override for worker workload. Supports `repository`, `tag`, and `pullPolicy`. Falls back to `global.image` and then `image`. |
| worker.config | object | `{}` | Additional worker-specific n8n config. |
| worker.secret | object | `{}` | Additional worker-specific n8n secrets. |
| worker.userFolder | string | `"/home/node"` | Worker user data folder (`N8N_USER_FOLDER`) and mount path for worker persistence volume. |
| worker.runner.authToken | string | `""` | Optional auth token override for worker runner/n8n pair. |
| worker.runner.authTokenFrom.secretKeyRef.name | string | `""` | Secret name override for worker runner auth token. |
| worker.runner.authTokenFrom.secretKeyRef.key | string | `""` | Secret key override for worker runner auth token. |
| worker.runner.mode | string | `""` | Optional runner mode override for worker deployment. |
| worker.runner.port | string | `nil` | Optional broker port override for worker deployment. |
| worker.runner.brokerListenAddress | string | `""` | Optional broker listen address override for worker deployment. |
| worker.runner.brokerUri | string | `""` | Optional broker URI override for worker task runner sidecar. Defaults to `http://127.0.0.1:<port>`. |
| worker.runner.image | object | `{}` | Optional image override for worker task runner sidecar. |
| worker.runner.extraEnv | list | `[]` | Additional env vars for worker task runner sidecar. |
| worker.runner.resources | object | `{}` | Resource overrides for worker task runner sidecar. |
| worker.runner.securityContext | object | `{}` | Security context overrides for worker task runner sidecar. |
| worker.runner.extraVolumeMounts | list | `[]` | Additional volume mounts for worker task runner sidecar (appended to runners.extraVolumeMounts). |
| worker.runner.command | list | `[]` | Optional command override for worker task runner sidecar. |
| worker.runner.args | list | `[]` | Optional args override for worker task runner sidecar. |
| worker.extraEnv | list | `[]` | Additional env vars for worker pods. Preferred format is a list of Kubernetes EnvVar objects. Backward-compatible map format is also supported by templates. Merged with `global.extraEnv`; component entries override by `name`. |
| worker.envFromConfigMaps | list | `[]` | Additional ConfigMaps loaded via `envFrom`. Merged with `global.envFromConfigMaps`. |
| worker.envFromSecrets | list | `[]` | Additional Secrets loaded via `envFrom`. Merged with `global.envFromSecrets`. |
| worker.concurrency | int | `10` | Number of jobs a worker processes in parallel. |
| worker.persistence.enabled | bool | `false` | Enable persistent storage for worker deployment. |
| worker.persistence.type | string | `"emptyDir"` | Persistence type for worker (`emptyDir`, `existing`, `dynamic`). |
| worker.replicaCount | int | `1` | Number of worker pods to run. |
| worker.deploymentStrategy.type | string | `"Recreate"` | Deployment strategy type for worker. |
| worker.deploymentAnnotations | object | `{}` | Deployment annotations for worker deployment. |
| worker.deploymentLabels | object | `{}` | Deployment labels for worker deployment. |
| worker.podAnnotations | object | `{}` | Pod annotations for worker deployment. |
| worker.podLabels | object | `{}` | Pod labels for worker deployment. |
| worker.podSecurityContext | object | `{}` | Set to `{}` to inherit from `global.podSecurityContext`. |
| worker.securityContext | object | `{}` | Set to `{}` to inherit from `global.securityContext`. |
| worker.lifecycle | object | `{}` | Container lifecycle hooks for worker deployment. |
| worker.command | list | `[]` | Override worker container command. |
| worker.commandArgs | list | `[]` | Override worker container args. |
| worker.healthCheck.enabled | bool | `true` | Enable worker health endpoints and Kubernetes liveness/readiness probes. Sets `QUEUE_HEALTH_CHECK_ACTIVE` on the worker and takes precedence over config, envFrom, and extraEnv values for this variable. |
| worker.livenessProbe.httpGet.path | string | `"/healthz"` | HTTP path for worker liveness probe. |
| worker.livenessProbe.httpGet.port | string | `"http"` | Port for worker liveness probe. |
| worker.readinessProbe.httpGet.path | string | `"/healthz/readiness"` | HTTP path for worker readiness probe. |
| worker.readinessProbe.httpGet.port | string | `"http"` | Port for worker readiness probe. |
| worker.initContainers | list | `[]` | Init containers for worker deployment. Appended after `global.initContainers`. |
| worker.service | object | `{"annotations":{},"port":80,"type":"ClusterIP"}` | Currently not used by templates. |
| worker.resources | object | `{}` | Set to `{}` to inherit from `global.resources`. |
| worker.autoscaling.enabled | bool | `false` | Enable HPA for worker deployment. |
| worker.autoscaling.minReplicas | int | `1` | Minimum replicas for worker HPA. |
| worker.autoscaling.maxReplicas | int | `100` | Maximum replicas for worker HPA. |
| worker.autoscaling.targetCPUUtilizationPercentage | int | `80` | Target average CPU utilization (percent) for worker HPA. |
| worker.nodeSelector | object | `{}` | Pod node selector for worker deployment. |
| worker.tolerations | list | `[]` | Pod tolerations for worker deployment. |
| worker.affinity | object | `{}` | Pod affinity for worker deployment. |
| worker.extraVolumes | list | `[]` | Extra pod volumes for worker pods. |
| worker.extraVolumeMounts | list | `[]` | Extra volume mounts for worker pods. |
| worker.terminationGracePeriodSeconds | int | `30` | Pod termination grace period in seconds for worker deployment. |
| webhook.enabled | bool | `false` | Enable webhook deployment. |
| webhook.image | object | `{}` | Optional image override for webhook workload. Supports `repository`, `tag`, and `pullPolicy`. Falls back to `global.image` and then `image`. |
| webhook.config | object | `{}` | Additional webhook-specific n8n config. |
| webhook.secret | object | `{}` | Additional webhook-specific n8n secrets. |
| webhook.userFolder | string | `"/home/node"` | Webhook user data folder (`N8N_USER_FOLDER`) and mount path for webhook persistence volume. |
| webhook.extraEnv | list | `[]` | Additional env vars for webhook pods. Preferred format is a list of Kubernetes EnvVar objects. Backward-compatible map format is also supported by templates. Merged with `global.extraEnv`; component entries override by `name`. |
| webhook.envFromConfigMaps | list | `[]` | Additional ConfigMaps loaded via `envFrom`. Merged with `global.envFromConfigMaps`. |
| webhook.envFromSecrets | list | `[]` | Additional Secrets loaded via `envFrom`. Merged with `global.envFromSecrets`. |
| webhook.persistence.enabled | bool | `false` | Enable persistent storage for webhook deployment. |
| webhook.persistence.type | string | `"emptyDir"` | Persistence type for webhook (`emptyDir`, `existing`, `dynamic`). |
| webhook.replicaCount | int | `1` | Number of webhook pods to run. |
| webhook.deploymentStrategy.type | string | `"Recreate"` | Deployment strategy type for webhook. |
| webhook.deploymentAnnotations | object | `{}` | Deployment annotations for webhook deployment. |
| webhook.deploymentLabels | object | `{}` | Deployment labels for webhook deployment. |
| webhook.podAnnotations | object | `{}` | Pod annotations for webhook deployment. |
| webhook.podLabels | object | `{}` | Pod labels for webhook deployment. |
| webhook.podSecurityContext | object | `{}` | Set to `{}` to inherit from `global.podSecurityContext`. |
| webhook.securityContext | object | `{}` | Set to `{}` to inherit from `global.securityContext`. |
| webhook.lifecycle | object | `{}` | Container lifecycle hooks for webhook deployment. |
| webhook.command | list | `[]` | Override webhook container command. |
| webhook.commandArgs | list | `[]` | Override webhook container args. |
| webhook.livenessProbe.httpGet.path | string | `"/healthz"` | HTTP path for webhook liveness probe. |
| webhook.livenessProbe.httpGet.port | string | `"http"` | Port for webhook liveness probe. |
| webhook.readinessProbe.httpGet.path | string | `"/healthz/readiness"` | HTTP path for webhook readiness probe. |
| webhook.readinessProbe.httpGet.port | string | `"http"` | Port for webhook readiness probe. |
| webhook.initContainers | list | `[]` | Init containers for webhook deployment. Appended after `global.initContainers`. |
| webhook.service.annotations | object | `{}` | Service annotations for webhook deployment. |
| webhook.service.type | string | `"ClusterIP"` | Service type for webhook deployment. |
| webhook.service.port | int | `80` | Service port for webhook deployment. |
| webhook.resources | object | `{}` | Set to `{}` to inherit from `global.resources`. |
| webhook.autoscaling.enabled | bool | `false` | Enable HPA for webhook deployment. |
| webhook.autoscaling.minReplicas | int | `1` | Minimum replicas for webhook HPA. |
| webhook.autoscaling.maxReplicas | int | `100` | Maximum replicas for webhook HPA. |
| webhook.autoscaling.targetCPUUtilizationPercentage | int | `80` | Target average CPU utilization (percent) for webhook HPA. |
| webhook.nodeSelector | object | `{}` | Pod node selector for webhook deployment. |
| webhook.tolerations | list | `[]` | Pod tolerations for webhook deployment. |
| webhook.affinity | object | `{}` | Pod affinity for webhook deployment. |
| webhook.extraVolumes | list | `[]` | Extra pod volumes for webhook pods. |
| webhook.extraVolumeMounts | list | `[]` | Extra volume mounts for webhook pods. |
| webhook.terminationGracePeriodSeconds | int | `30` | Pod termination grace period in seconds for webhook deployment. |
| webhook.mcp.enabled | bool | `false` | Enable MCP ingress routing. Production triggers (`/mcp/`) use the webhook service when `webhook.enabled=true`, otherwise main. Test triggers (`/mcp-test/`) and instance-level MCP paths use main. Trigger paths follow each ingress base path. |
| webhook.mcp.ingress.paths | list | `["/mcp-server/"]` | Instance-level MCP paths routed to the main n8n service. These are absolute paths, independent of the ingress base path. |
| webhook.mcp.ingress.pathType | string | `"Prefix"` | Path type for instance-level MCP ingress paths. Trigger paths always use `Prefix`. |
| extraManifests | list | `[]` | Additional static Kubernetes manifests rendered with the chart. |
| extraTemplateManifests | list | `[]` | Additional templated manifests rendered with Helm context. |
| valkey | object | `{"enabled":false}` | Valkey dependency values. |
