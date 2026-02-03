{{- define "myapp.name" -}}
{{- default .Chart.Name .Values.global.name -}}
{{- end -}}

{{/*
Common labels
*/}}
{{- define "myapp.labels" -}}
{{- if .Chart.AppVersion }}
version: {{ .Chart.AppVersion }}
{{- end }}
environment: {{ .Values.global.environment }}
{{- end -}}

{{/*
Frontend labels
*/}}
{{- define "myapp.frontend.labels" -}}
{{ include "myapp.labels" .}}
app: frontend
{{- end -}}

{{/*
Backend labels
*/}}
{{- define "myapp.backend.labels" -}}
{{ include "myapp.labels" . }}
app: backend
{{- end -}}


{{/*
Database labels
*/}}
{{- define "myapp.database.labels" -}}
{{ include "myapp.labels" . }}
app: database
{{- end -}}

{{/*
Service Account Name
*/}}
{{- define "myapp.serviceAccount" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "myapp.name" .) .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end }}
{{- end -}}