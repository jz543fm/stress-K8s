{{- define "stress-k8s.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}

{{- define "stress-k8s.labels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "stress-k8s.selectorLabels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "stress-k8s.args" -}}
{{- $s := .Values.stress -}}
{{- if gt (int ($s.cpu | default 0)) 0 }}
- "--cpu"
- {{ ($s.cpu | default 0) | quote }}
{{- end }}
{{- if gt (int ($s.ioWorkers | default 0)) 0 }}
- "--io"
- {{ ($s.ioWorkers | default 0) | quote }}
{{- end }}
{{- if gt (int ($s.vmWorkers | default 0)) 0 }}
- "--vm"
- {{ ($s.vmWorkers | default 0) | quote }}
{{- if $s.vmBytes }}
- "--vm-bytes"
- {{ $s.vmBytes | quote }}
{{- end }}
{{- if $s.vmStride }}
- "--vm-stride"
- {{ $s.vmStride | quote }}
{{- end }}
{{- if hasKey $s "vmHang" }}
{{- if gt (int ($s.vmHang | default 0)) 0 }}
- "--vm-hang"
- {{ ($s.vmHang | default 0) | quote }}
{{- end }}
{{- end }}
{{- if ($s.vmKeep | default false) }}
- "--vm-keep"
{{- end }}
{{- end }}
{{- if gt (int ($s.hddWorkers | default 0)) 0 }}
- "--hdd"
- {{ ($s.hddWorkers | default 0) | quote }}
{{- if $s.hddBytes }}
- "--hdd-bytes"
- {{ $s.hddBytes | quote }}
{{- end }}
{{- if ($s.hddNoclean | default false) }}
- "--hdd-noclean"
{{- end }}
{{- end }}
{{- if gt (int ($s.timeout | default 0)) 0 }}
- "--timeout"
- {{ ($s.timeout | default 0) | quote }}
{{- end }}
{{- if hasKey $s "backoff" }}
{{- if gt (int ($s.backoff | default 0)) 0 }}
- "--backoff"
- {{ ($s.backoff | default 0) | quote }}
{{- end }}
{{- end }}
{{- if ($s.quiet | default false) }}
- "--quiet"
{{- end }}
{{- if ($s.verbose | default false) }}
- "--verbose"
{{- end }}
{{- end -}}

{{- define "stress-k8s.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "stress-k8s.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{- define "stress-k8s.namespace" -}}
{{- default .Release.Namespace .Values.namespace }}
{{- end }}