{{/*
Kubernetes Master Helm Tool - Template Helpers
Comprehensive helper functions for all Kubernetes resources
*/}}

{{/*
Expand the name of the chart.
*/}}
{{- define "k8s-master-tool.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "k8s-master-tool.fullname" -}}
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
{{- define "k8s-master-tool.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels - Applied to all resources
*/}}
{{- define "k8s-master-tool.labels" -}}
helm.sh/chart: {{ include "k8s-master-tool.chart" . }}
{{ include "k8s-master-tool.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- with .Values.global.commonLabels }}
{{ toYaml . }}
{{- end }}
{{- with .Values.app.labels }}
{{ toYaml . }}
{{- end }}
{{- end }}

{{/*
Selector labels - Used for pod selectors
*/}}
{{- define "k8s-master-tool.selectorLabels" -}}
app.kubernetes.io/name: {{ include "k8s-master-tool.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "k8s-master-tool.serviceAccountName" -}}
{{- if .Values.security.serviceAccount.create }}
{{- default (include "k8s-master-tool.fullname" .) .Values.security.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.security.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Generate container image reference
*/}}
{{- define "k8s-master-tool.image" -}}
{{- $registry := .Values.global.imageRegistry -}}
{{- $repository := .Values.app.image.repository -}}
{{- $tag := .Values.app.image.tag | toString -}}
{{- if $registry }}
{{- printf "%s/%s:%s" $registry $repository $tag }}
{{- else }}
{{- printf "%s:%s" $repository $tag }}
{{- end }}
{{- end }}

{{/*
Generate resource requirements for a container
Context should be the container object
*/}}
{{- define "k8s-master-tool.resources" -}}
{{- if .resources }}
resources:
  {{- if .resources.limits }}
  limits:
    {{- if .resources.limits.cpu }}
    cpu: {{ .resources.limits.cpu }}
    {{- end }}
    {{- if .resources.limits.memory }}
    memory: {{ .resources.limits.memory }}
    {{- end }}
  {{- end }}
  {{- if .resources.requests }}
  requests:
    {{- if .resources.requests.cpu }}
    cpu: {{ .resources.requests.cpu }}
    {{- end }}
    {{- if .resources.requests.memory }}
    memory: {{ .resources.requests.memory }}
    {{- end }}
  {{- end }}
{{- end }}
{{- end }}

{{/*
Generate liveness probe for a container
Context should be the container object
*/}}
{{- define "k8s-master-tool.livenessProbe" -}}
{{- if .livenessProbe.enabled }}
livenessProbe:
  {{- if .livenessProbe.httpGet }}
  httpGet:
    path: {{ .livenessProbe.httpGet.path }}
    port: {{ .livenessProbe.httpGet.port }}
    {{- if .livenessProbe.httpGet.scheme }}
    scheme: {{ .livenessProbe.httpGet.scheme }}
    {{- end }}
  {{- else if .livenessProbe.tcpSocket }}
  tcpSocket:
    port: {{ .livenessProbe.tcpSocket.port }}
  {{- else if .livenessProbe.exec }}
  exec:
    command:
    {{- range .livenessProbe.exec.command }}
    - {{ . | quote }}
    {{- end }}
  {{- end }}
  initialDelaySeconds: {{ .livenessProbe.initialDelaySeconds | default 30 }}
  periodSeconds: {{ .livenessProbe.periodSeconds | default 10 }}
  timeoutSeconds: {{ .livenessProbe.timeoutSeconds | default 5 }}
  failureThreshold: {{ .livenessProbe.failureThreshold | default 3 }}
  successThreshold: {{ .livenessProbe.successThreshold | default 1 }}
{{- end }}
{{- end }}

{{/*
Generate readiness probe for a container
Context should be the container object
*/}}
{{- define "k8s-master-tool.readinessProbe" -}}
{{- if .readinessProbe.enabled }}
readinessProbe:
  {{- if .readinessProbe.httpGet }}
  httpGet:
    path: {{ .readinessProbe.httpGet.path }}
    port: {{ .readinessProbe.httpGet.port }}
    {{- if .readinessProbe.httpGet.scheme }}
    scheme: {{ .readinessProbe.httpGet.scheme }}
    {{- end }}
  {{- else if .readinessProbe.tcpSocket }}
  tcpSocket:
    port: {{ .readinessProbe.tcpSocket.port }}
  {{- else if .readinessProbe.exec }}
  exec:
    command:
    {{- range .readinessProbe.exec.command }}
    - {{ . | quote }}
    {{- end }}
  {{- end }}
  initialDelaySeconds: {{ .readinessProbe.initialDelaySeconds | default 5 }}
  periodSeconds: {{ .readinessProbe.periodSeconds | default 5 }}
  timeoutSeconds: {{ .readinessProbe.timeoutSeconds | default 3 }}
  failureThreshold: {{ .readinessProbe.failureThreshold | default 3 }}
  successThreshold: {{ .readinessProbe.successThreshold | default 1 }}
{{- end }}
{{- end }}

{{/*
Generate startup probe for a container
Context should be the container object
*/}}
{{- define "k8s-master-tool.startupProbe" -}}
{{- if .startupProbe.enabled }}
startupProbe:
  {{- if .startupProbe.httpGet }}
  httpGet:
    path: {{ .startupProbe.httpGet.path }}
    port: {{ .startupProbe.httpGet.port }}
    {{- if .startupProbe.httpGet.scheme }}
    scheme: {{ .startupProbe.httpGet.scheme }}
    {{- end }}
  {{- else if .startupProbe.tcpSocket }}
  tcpSocket:
    port: {{ .startupProbe.tcpSocket.port }}
  {{- else if .startupProbe.exec }}
  exec:
    command:
    {{- range .startupProbe.exec.command }}
    - {{ . | quote }}
    {{- end }}
  {{- end }}
  initialDelaySeconds: {{ .startupProbe.initialDelaySeconds | default 10 }}
  periodSeconds: {{ .startupProbe.periodSeconds | default 10 }}
  timeoutSeconds: {{ .startupProbe.timeoutSeconds | default 5 }}
  failureThreshold: {{ .startupProbe.failureThreshold | default 30 }}
  successThreshold: {{ .startupProbe.successThreshold | default 1 }}
{{- end }}
{{- end }}

{{/*
Generate security context for pods
*/}}
{{- define "k8s-master-tool.podSecurityContext" -}}
{{- if .Values.security.podSecurityContext }}
securityContext:
  {{- if .Values.security.podSecurityContext.runAsUser }}
  runAsUser: {{ .Values.security.podSecurityContext.runAsUser }}
  {{- end }}
  {{- if .Values.security.podSecurityContext.runAsGroup }}
  runAsGroup: {{ .Values.security.podSecurityContext.runAsGroup }}
  {{- end }}
  {{- if .Values.security.podSecurityContext.runAsNonRoot }}
  runAsNonRoot: {{ .Values.security.podSecurityContext.runAsNonRoot }}
  {{- end }}
  {{- if .Values.security.podSecurityContext.fsGroup }}
  fsGroup: {{ .Values.security.podSecurityContext.fsGroup }}
  {{- end }}
  {{- if .Values.security.podSecurityContext.seccompProfile }}
  seccompProfile:
    type: {{ .Values.security.podSecurityContext.seccompProfile.type }}
  {{- end }}
{{- end }}
{{- end }}

{{/*
Generate security context for containers
Context should be the container object or .Values.security.securityContext
*/}}
{{- define "k8s-master-tool.securityContext" -}}
{{- if .securityContext }}
securityContext:
  {{- if .securityContext.allowPrivilegeEscalation }}
  allowPrivilegeEscalation: {{ .securityContext.allowPrivilegeEscalation }}
  {{- end }}
  {{- if .securityContext.capabilities }}
  capabilities:
    {{- if .securityContext.capabilities.add }}
    add:
    {{- range .securityContext.capabilities.add }}
    - {{ . }}
    {{- end }}
    {{- end }}
    {{- if .securityContext.capabilities.drop }}
    drop:
    {{- range .securityContext.capabilities.drop }}
    - {{ . }}
    {{- end }}
    {{- end }}
  {{- end }}
  {{- if .securityContext.readOnlyRootFilesystem }}
  readOnlyRootFilesystem: {{ .securityContext.readOnlyRootFilesystem }}
  {{- end }}
  {{- if .securityContext.runAsNonRoot }}
  runAsNonRoot: {{ .securityContext.runAsNonRoot }}
  {{- end }}
  {{- if .securityContext.runAsUser }}
  runAsUser: {{ .securityContext.runAsUser }}
  {{- end }}
{{- end }}
{{- end }}

{{/*
Generate lifecycle hooks for a container
*/}}
{{- define "k8s-master-tool.lifecycle" -}}
{{- if .lifecycle }}
lifecycle:
  {{- if .lifecycle.postStart }}
  postStart:
    {{- toYaml .lifecycle.postStart | nindent 4 }}
  {{- end }}
  {{- if .lifecycle.preStop }}
  preStop:
    {{- toYaml .lifecycle.preStop | nindent 4 }}
  {{- end }}
{{- end }}
{{- end }}

{{/*
Generate command and args for a container
*/}}
{{- define "k8s-master-tool.command" -}}
{{- if .command }}
command:
  {{- range .command }}
  - {{ . | quote }}
  {{- end }}
{{- end }}
{{- if .args }}
args:
  {{- range .args }}
  - {{ . | quote }}
  {{- end }}
{{- end }}
{{- if .workingDir }}
workingDir: {{ .workingDir | quote }}
{{- end }}
{{- end }}

{{/*
Generate host aliases for a pod
*/}}
{{- define "k8s-master-tool.hostAliases" -}}
{{- if .Values.workload.podTemplate.hostAliases }}
hostAliases:
  {{- toYaml .Values.workload.podTemplate.hostAliases | nindent 2 }}
{{- end }}
{{- end }}

{{/*
Generate node selector
Merges podTemplate selectors with cloud provider specific selectors
*/}}
{{- define "k8s-master-tool.nodeSelector" -}}
{{- $nodeSelector := merge (dict) (.Values.workload.podTemplate.nodeSelector | default dict) -}}
{{- if eq .Values.global.cloudProvider "aws" }}
  {{- if .Values.cloudProvider.aws.spotInstances.enabled }}
    {{- $nodeSelector = merge $nodeSelector .Values.cloudProvider.aws.spotInstances.nodeSelector -}}
  {{- end }}
{{- end }}
{{- if $nodeSelector }}
nodeSelector:
{{ toYaml $nodeSelector | indent 2 }}
{{- end }}
{{- end }}

{{/*
Generate tolerations
Merges podTemplate tolerations with cloud provider specific tolerations
*/}}
{{- define "k8s-master-tool.tolerations" -}}
{{- $tolerations := .Values.workload.podTemplate.tolerations | default list -}}
{{- if eq .Values.global.cloudProvider "aws" }}
  {{- if .Values.cloudProvider.aws.spotInstances.enabled }}
    {{- $tolerations = concat $tolerations .Values.cloudProvider.aws.spotInstances.tolerations -}}
  {{- end }}
{{- end }}
{{- if $tolerations }}
tolerations:
{{ toYaml $tolerations | indent 0 }}
{{- end }}
{{- end }}

{{/*
Generate affinity rules
Merges podTemplate affinity with global affinity
*/}}
{{- define "k8s-master-tool.affinity" -}}
{{- $affinity := .Values.workload.podTemplate.affinity | default .Values.affinity -}}
{{- if $affinity }}
affinity:
{{ toYaml $affinity | indent 2 }}
{{- end }}
{{- end }}

{{/*
Generate annotations for cloud providers
*/}}
{{- define "k8s-master-tool.serviceAnnotations" -}}
{{- $annotations := dict -}}
{{- if .Values.networking.service.annotations }}
  {{- $annotations = merge $annotations .Values.networking.service.annotations -}}
{{- end }}
{{- if eq .Values.global.cloudProvider "aws" }}
  {{- if .Values.cloudProvider.aws.loadBalancerController.enabled }}
    {{- $annotations = merge $annotations .Values.cloudProvider.aws.loadBalancerController.annotations -}}
  {{- end }}
{{- else if eq .Values.global.cloudProvider "azure" }}
  {{- if .Values.cloudProvider.azure.loadBalancer.enabled }}
    {{- $annotations = merge $annotations .Values.cloudProvider.azure.loadBalancer.annotations -}}
  {{- end }}
{{- else if eq .Values.global.cloudProvider "gcp" }}
  {{- if .Values.cloudProvider.gcp.loadBalancer.enabled }}
    {{- $annotations = merge $annotations .Values.cloudProvider.gcp.loadBalancer.annotations -}}
  {{- end }}
{{- end }}
{{- if $annotations }}
annotations:
{{ toYaml $annotations | indent 2 }}
{{- end }}
{{- end }}

{{/*
Generate storage class based on cloud provider
*/}}
{{- define "k8s-master-tool.storageClass" -}}
{{- if .Values.storage.persistence.storageClass }}
{{- .Values.storage.persistence.storageClass }}
{{- else }}
  {{- if eq .Values.global.cloudProvider "aws" }}
    {{- .Values.storage.storageClasses.aws.gp3 | default "gp3" }}
  {{- else if eq .Values.global.cloudProvider "azure" }}
    {{- .Values.storage.storageClasses.azure.premium | default "managed-premium" }}
  {{- else if eq .Values.global.cloudProvider "gcp" }}
    {{- .Values.storage.storageClasses.gcp.ssd | default "standard-rwo" }}
  {{- else }}
    {{- "default" }}
  {{- end }}
{{- end }}
{{- end }}

{{/*
Validate workload type
*/}}
{{- define "k8s-master-tool.validateWorkloadType" -}}
{{- $validTypes := list "deployment" "statefulset" "daemonset" "job" "cronjob" -}}
{{- if not (has .Values.workload.type $validTypes) }}
  {{- fail (printf "Invalid workload type '%s'. Must be one of: %s" .Values.workload.type (join ", " $validTypes)) }}
{{- end }}
{{- end }}

{{/*
Check if workload supports replicas
*/}}
{{- define "k8s-master-tool.supportsReplicas" -}}
{{- $replicaTypes := list "deployment" "statefulset" -}}
{{- has .Values.workload.type $replicaTypes -}}
{{- end }}

{{/*
Check if workload supports HPA
*/}}
{{- define "k8s-master-tool.supportsHPA" -}}
{{- $hpaTypes := list "deployment" "statefulset" -}}
{{- has .Values.workload.type $hpaTypes -}}
{{- end }}

{{/*
Map workload type to Kubernetes Kind
*/}}
{{- define "k8s-master-tool.workloadKind" -}}
{{- if eq .Values.workload.type "deployment" -}}
{{- "Deployment" -}}
{{- else if eq .Values.workload.type "statefulset" -}}
{{- "StatefulSet" -}}
{{- else if eq .Values.workload.type "daemonset" -}}
{{- "DaemonSet" -}}
{{- else if eq .Values.workload.type "job" -}}
{{- "Job" -}}
{{- else if eq .Values.workload.type "cronjob" -}}
{{- "CronJob" -}}
{{- end -}}
{{- end }}

{{/*
Get priority class name
*/}}
{{- define "k8s-master-tool.priorityClassName" -}}
{{- if .Values.workload.priorityClassName -}}
{{- .Values.workload.priorityClassName -}}
{{- else if .Values.advanced.priorityClass.enabled -}}
{{- .Values.advanced.priorityClass.name | default (include "k8s-master-tool.fullname" .) -}}
{{- end -}}
{{- end }}

{{/*
Generate environment variables for a container
Context should be the container object
*/}}
{{- define "k8s-master-tool.env" -}}
{{- if or .env .envFrom }}
env:
{{- range .env }}
- name: {{ .name }}
  {{- if .value }}
  value: {{ .value | quote }}
  {{- else if .valueFrom }}
  valueFrom:
    {{- if .valueFrom.secretKeyRef }}
    secretKeyRef:
      name: {{ .valueFrom.secretKeyRef.name | quote }}
      key: {{ .valueFrom.secretKeyRef.key | quote }}
    {{- else if .valueFrom.fieldRef }}
    fieldRef:
      fieldPath: {{ .valueFrom.fieldRef.fieldPath | quote }}
    {{- else if .valueFrom.resourceFieldRef }}
    resourceFieldRef:
      containerName: {{ .valueFrom.resourceFieldRef.containerName | default .name | quote }}
      resource: {{ .valueFrom.resourceFieldRef.resource | quote }}
      {{- if .valueFrom.resourceFieldRef.divisor }}
      divisor: {{ .valueFrom.resourceFieldRef.divisor | quote }}
      {{- end }}
    {{- end }}
  {{- end }}
{{- end }}
{{- if .envFrom }}
envFrom:
{{- range .envFrom }}
{{- if .configMapRef }}
- configMapRef:
    name: {{ .configMapRef.name }}
{{- else if .secretRef }}
- secretRef:
    name: {{ .secretRef.name }}
{{- end }}
{{- end }}
{{- end }}
{{- end }}
{{- end }}