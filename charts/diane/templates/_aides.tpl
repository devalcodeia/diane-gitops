{{- define "diane.nom" -}}{{ .Release.Name }}{{- end -}}
{{- define "diane.etiquettes" -}}
app.kubernetes.io/name: diane
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
{{- define "diane.selecteur" -}}
app.kubernetes.io/name: diane
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
{{- define "diane.selecteurTexte" -}}
{{- $l := list -}}{{- range $k, $v := .Values.selecteurSi -}}{{- $l = append $l (printf "%s=%s" $k $v) -}}{{- end -}}
{{- join "," $l -}}
{{- end -}}
