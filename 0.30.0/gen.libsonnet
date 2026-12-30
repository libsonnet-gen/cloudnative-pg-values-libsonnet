{
  // Operator configuration.
  config: {
    // This option determines if the operator is responsible for observing
    // events across the entire Kubernetes cluster or if its focus should be
    // narrowed down to the specific namespace within which it has been deployed.
    // When `false`, webhook configurations and cluster-scoped RBAC objects are
    // suffixed with the namespace, and webhooks only intercept the watched
    // namespaces. Requires operator >= 1.30.0. See "Single namespace
    // installation" in the README.
    //
    // Default: `true`
    withClusterWide(clusterWide): { config+: { clusterWide: clusterWide } },
    // Specifies whether the secret should be created.
    //
    // Default: `true`
    withCreate(create): { config+: { create: create } },
    // The content of the configmap/secret, see
    // https://cloudnative-pg.io/documentation/current/operator_conf/#available-options
    // for all the available options.
    withData(data): { config+: { data: data } },
    // The content of the configmap/secret, see
    // https://cloudnative-pg.io/documentation/current/operator_conf/#available-options
    // for all the available options.
    //
    // **Note:** This function merges passed data with existing values
    withDataMixin(data): { config+: { data+: data } },
    // The maximum number of concurrent reconciles. Defaults to 10.
    //
    // Default: `10`
    withMaxConcurrentReconciles(maxConcurrentReconciles): { config+: { maxConcurrentReconciles: maxConcurrentReconciles } },
    // The name of the configmap/secret to use.
    //
    // Default: `"cnpg-controller-manager-config"`
    withName(name): { config+: { name: name } },
    // Specifies whether it should be stored in a secret, instead of a configmap.
    //
    // Default: `false`
    withSecret(secret): { config+: { secret: secret } },
  },
  // Container Security Context.
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { containerSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Default: `10001`
    withRunAsGroup(runAsGroup): { containerSecurityContext+: { runAsGroup: runAsGroup } },
    // Default: `10001`
    withRunAsUser(runAsUser): { containerSecurityContext+: { runAsUser: runAsUser } },
    withSeccompProfile(seccompProfile): { containerSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { containerSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  crds: {
    // Specifies whether the CRDs should be created when installing the chart.
    //
    // Default: `true`
    withCreate(create): { crds+: { create: create } },
  },
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"ghcr.io/cloudnative-pg/cloudnative-pg"`
    withRepository(repository): { image+: { repository: repository } },
    // Overrides the image tag whose default is the chart appVersion.
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  // Transforms each element using the function f.
  mapAdditionalArgs(f): { additionalArgs: std.map(f, super.additionalArgs) },
  // Transforms each element using the function f.
  mapAdditionalEnv(f): { additionalEnv: std.map(f, super.additionalEnv) },
  // Transforms each element using the function f.
  mapAdditionalVolumeMounts(f): { additionalVolumeMounts: std.map(f, super.additionalVolumeMounts) },
  // Transforms each element using the function f.
  mapAdditionalVolumes(f): { additionalVolumes: std.map(f, super.additionalVolumes) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  monitoring: {
    grafanaDashboard: {
      // Annotations that ConfigMaps can have to get configured in Grafana.
      withAnnotations(annotations): { monitoring+: { grafanaDashboard+: { annotations: annotations } } },
      // Annotations that ConfigMaps can have to get configured in Grafana.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { monitoring+: { grafanaDashboard+: { annotations+: annotations } } },
      // The name of the ConfigMap containing the dashboard.
      //
      // Default: `"cnpg-grafana-dashboard"`
      withConfigMapName(configMapName): { monitoring+: { grafanaDashboard+: { configMapName: configMapName } } },
      // Default: `false`
      withCreate(create): { monitoring+: { grafanaDashboard+: { create: create } } },
      // Labels that ConfigMaps should have to get configured in Grafana.
      withLabels(labels): { monitoring+: { grafanaDashboard+: { labels: labels } } },
      // Labels that ConfigMaps should have to get configured in Grafana.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { monitoring+: { grafanaDashboard+: { labels+: labels } } },
      // Allows overriding the namespace where the ConfigMap will be created, defaulting to the same one as the Release.
      //
      // Default: `""`
      withNamespace(namespace): { monitoring+: { grafanaDashboard+: { namespace: namespace } } },
      // Label that ConfigMaps should have to be loaded as dashboards. DEPRECATED: Use labels instead.
      //
      // Default: `"grafana_dashboard"`
      withSidecarLabel(sidecarLabel): { monitoring+: { grafanaDashboard+: { sidecarLabel: sidecarLabel } } },
      // Label value that ConfigMaps should have to be loaded as dashboards. DEPRECATED: Use labels instead.
      //
      // Default: `"1"`
      withSidecarLabelValue(sidecarLabelValue): { monitoring+: { grafanaDashboard+: { sidecarLabelValue: sidecarLabelValue } } },
    },
    // Transforms each element using the function f.
    mapPodMonitorMetricRelabelings(f): { monitoring+: { podMonitorMetricRelabelings: std.map(f, super.podMonitorMetricRelabelings) } },
    // Transforms each element using the function f.
    mapPodMonitorRelabelings(f): { monitoring+: { podMonitorRelabelings: std.map(f, super.podMonitorRelabelings) } },
    withGrafanaDashboard(grafanaDashboard): { monitoring+: { grafanaDashboard: grafanaDashboard } },
    // **Note:** This function merges passed data with existing values
    withGrafanaDashboardMixin(grafanaDashboard): { monitoring+: { grafanaDashboard+: grafanaDashboard } },
    // Additional labels for the podMonitor
    withPodMonitorAdditionalLabels(podMonitorAdditionalLabels): { monitoring+: { podMonitorAdditionalLabels: podMonitorAdditionalLabels } },
    // Additional labels for the podMonitor
    //
    // **Note:** This function merges passed data with existing values
    withPodMonitorAdditionalLabelsMixin(podMonitorAdditionalLabels): { monitoring+: { podMonitorAdditionalLabels+: podMonitorAdditionalLabels } },
    // Specifies whether the monitoring should be enabled. Requires Prometheus Operator CRDs.
    //
    // Default: `false`
    withPodMonitorEnabled(podMonitorEnabled): { monitoring+: { podMonitorEnabled: podMonitorEnabled } },
    // Metrics relabel configurations to apply to samples before ingestion.
    withPodMonitorMetricRelabelings(podMonitorMetricRelabelings): { monitoring+: { podMonitorMetricRelabelings: if std.isArray(v=podMonitorMetricRelabelings) then podMonitorMetricRelabelings else [podMonitorMetricRelabelings] } },
    // Metrics relabel configurations to apply to samples before ingestion.
    //
    // **Note:** This function appends passed data to existing values
    withPodMonitorMetricRelabelingsMixin(podMonitorMetricRelabelings): { monitoring+: { podMonitorMetricRelabelings+: if std.isArray(v=podMonitorMetricRelabelings) then podMonitorMetricRelabelings else [podMonitorMetricRelabelings] } },
    // Relabel configurations to apply to samples before scraping.
    withPodMonitorRelabelings(podMonitorRelabelings): { monitoring+: { podMonitorRelabelings: if std.isArray(v=podMonitorRelabelings) then podMonitorRelabelings else [podMonitorRelabelings] } },
    // Relabel configurations to apply to samples before scraping.
    //
    // **Note:** This function appends passed data to existing values
    withPodMonitorRelabelingsMixin(podMonitorRelabelings): { monitoring+: { podMonitorRelabelings+: if std.isArray(v=podMonitorRelabelings) then podMonitorRelabelings else [podMonitorRelabelings] } },
    // Scheme to use when scraping the metrics endpoint. Set it to `https` when
    // TLS is enabled on the operator metrics server through `METRICS_CERT_DIR`.
    //
    // Allowed values: `""`, `"http"`, `"https"`, `"HTTP"`, `"HTTPS"`
    //
    // Default: `""`
    withPodMonitorScheme(podMonitorScheme): { monitoring+: { podMonitorScheme: podMonitorScheme } },
    // TLS configuration to use when scraping the metrics endpoint, which can be templated.
    withPodMonitorTLSConfig(podMonitorTLSConfig): { monitoring+: { podMonitorTLSConfig: podMonitorTLSConfig } },
    // TLS configuration to use when scraping the metrics endpoint, which can be templated.
    //
    // **Note:** This function merges passed data with existing values
    withPodMonitorTLSConfigMixin(podMonitorTLSConfig): { monitoring+: { podMonitorTLSConfig+: podMonitorTLSConfig } },
  },
  // Default monitoring queries
  monitoringQueriesConfigMap: {
    // The name of the default monitoring configmap.
    //
    // Default: `"cnpg-default-monitoring"`
    withName(name): { monitoringQueriesConfigMap+: { name: name } },
    // A string representation of a YAML defining monitoring queries.
    //
    // Default: `"backends:\n  query: |\n    SELECT sa.datname\n      , sa.usename\n      , sa.application_name\n      , states.state\n  ...`
    withQueries(queries): { monitoringQueriesConfigMap+: { queries: queries } },
  },
  // Pod disruption budget for the operator. Exactly one of `minAvailable` or
  // `maxUnavailable` must be set when enabled. This does not configure the
  // disruption budgets managed by CloudNativePG for database clusters.
  podDisruptionBudget: {
    // Specifies whether the pod disruption budget should be created.
    //
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // Maximum number or percentage of operator pods that may be unavailable.
    // Mutually exclusive with `minAvailable`.
    //
    // Default: `"null"`
    withMaxUnavailable(maxUnavailable): { podDisruptionBudget+: { maxUnavailable: maxUnavailable } },
    // Minimum number or percentage of operator pods that must remain available.
    // Mutually exclusive with `maxUnavailable`.
    //
    // Default: `1`
    withMinAvailable(minAvailable): { podDisruptionBudget+: { minAvailable: minAvailable } },
    // Policy for evicting unhealthy operator pods. An empty value uses the
    // Kubernetes default (`IfHealthyBudget`).
    //
    // Allowed values: `""`, `"IfHealthyBudget"`, `"AlwaysAllow"`
    //
    // Default: `""`
    withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } },
  },
  // Security Context for the whole pod.
  podSecurityContext: {
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { podSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { podSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    withSeccompProfile(seccompProfile): { podSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { podSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  rbac: {
    // Aggregate ClusterRoles to Kubernetes default user-facing roles.
    // Ref: https://kubernetes.io/docs/reference/access-authn-authz/rbac/#user-facing-roles
    //
    // Default: `false`
    withAggregateClusterRoles(aggregateClusterRoles): { rbac+: { aggregateClusterRoles: aggregateClusterRoles } },
    // Specifies whether ClusterRole and ClusterRoleBinding should be created.
    //
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
  },
  scratchData: {
    // EmptyDir options for the scratch-data volume.
    withEmptyDir(emptyDir): { scratchData+: { emptyDir: emptyDir } },
    // EmptyDir options for the scratch-data volume.
    //
    // **Note:** This function merges passed data with existing values
    withEmptyDirMixin(emptyDir): { scratchData+: { emptyDir+: emptyDir } },
  },
  service: {
    // Transforms each element using the function f.
    mapIpFamilies(f): { service+: { ipFamilies: std.map(f, super.ipFamilies) } },
    // Sets the families that should be supported and the order in which they should be applied to ClusterIP as well. Can be IPv4 and/or IPv6.
    withIpFamilies(ipFamilies): { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // Sets the families that should be supported and the order in which they should be applied to ClusterIP as well. Can be IPv4 and/or IPv6.
    //
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // Set the ip family policy to configure dual-stack see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services)
    //
    // Default: `""`
    withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipFamilyPolicy: ipFamilyPolicy } },
    // The name of the Webhook Service.
    //
    // Default: `"cnpg-webhook-service"`
    withName(name): { service+: { name: name } },
    // Default: `443`
    withPort(port): { service+: { port: port } },
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Specifies whether the service account should be created.
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the service account to use.
    // If not set and create is true, a name is generated using the fullname template.
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  // The webhook configuration.
  webhook: {
    livenessProbe: {
      // Default: `3`
      withInitialDelaySeconds(initialDelaySeconds): { webhook+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    mutating: {
      // Default: `true`
      withCreate(create): { webhook+: { mutating+: { create: create } } },
      // Default: `"Fail"`
      withFailurePolicy(failurePolicy): { webhook+: { mutating+: { failurePolicy: failurePolicy } } },
    },
    readinessProbe: {
      // Default: `3`
      withInitialDelaySeconds(initialDelaySeconds): { webhook+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    startupProbe: {
      // Default: `6`
      withFailureThreshold(failureThreshold): { webhook+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Default: `5`
      withPeriodSeconds(periodSeconds): { webhook+: { startupProbe+: { periodSeconds: periodSeconds } } },
    },
    validating: {
      // Default: `true`
      withCreate(create): { webhook+: { validating+: { create: create } } },
      // Default: `"Fail"`
      withFailurePolicy(failurePolicy): { webhook+: { validating+: { failurePolicy: failurePolicy } } },
    },
    withLivenessProbe(livenessProbe): { webhook+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { webhook+: { livenessProbe+: livenessProbe } },
    withMutating(mutating): { webhook+: { mutating: mutating } },
    // **Note:** This function merges passed data with existing values
    withMutatingMixin(mutating): { webhook+: { mutating+: mutating } },
    // Default: `9443`
    withPort(port): { webhook+: { port: port } },
    withReadinessProbe(readinessProbe): { webhook+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { webhook+: { readinessProbe+: readinessProbe } },
    withStartupProbe(startupProbe): { webhook+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { webhook+: { startupProbe+: startupProbe } },
    withValidating(validating): { webhook+: { validating: validating } },
    // **Note:** This function merges passed data with existing values
    withValidatingMixin(validating): { webhook+: { validating+: validating } },
  },
  // Additional arguments to be added to the operator's args list.
  withAdditionalArgs(additionalArgs): { additionalArgs: if std.isArray(v=additionalArgs) then additionalArgs else [additionalArgs] },
  // Additional arguments to be added to the operator's args list.
  //
  // **Note:** This function appends passed data to existing values
  withAdditionalArgsMixin(additionalArgs): { additionalArgs+: if std.isArray(v=additionalArgs) then additionalArgs else [additionalArgs] },
  // Array containing extra environment variables which can be templated.
  withAdditionalEnv(additionalEnv): { additionalEnv: if std.isArray(v=additionalEnv) then additionalEnv else [additionalEnv] },
  // Array containing extra environment variables which can be templated.
  //
  // **Note:** This function appends passed data to existing values
  withAdditionalEnvMixin(additionalEnv): { additionalEnv+: if std.isArray(v=additionalEnv) then additionalEnv else [additionalEnv] },
  // Array containing extra volume mounts to be added to the operator container, which can be templated.
  withAdditionalVolumeMounts(additionalVolumeMounts): { additionalVolumeMounts: if std.isArray(v=additionalVolumeMounts) then additionalVolumeMounts else [additionalVolumeMounts] },
  // Array containing extra volume mounts to be added to the operator container, which can be templated.
  //
  // **Note:** This function appends passed data to existing values
  withAdditionalVolumeMountsMixin(additionalVolumeMounts): { additionalVolumeMounts+: if std.isArray(v=additionalVolumeMounts) then additionalVolumeMounts else [additionalVolumeMounts] },
  // Array containing extra volumes to be added to the operator pod, which can be templated.
  withAdditionalVolumes(additionalVolumes): { additionalVolumes: if std.isArray(v=additionalVolumes) then additionalVolumes else [additionalVolumes] },
  // Array containing extra volumes to be added to the operator pod, which can be templated.
  //
  // **Note:** This function appends passed data to existing values
  withAdditionalVolumesMixin(additionalVolumes): { additionalVolumes+: if std.isArray(v=additionalVolumes) then additionalVolumes else [additionalVolumes] },
  // Affinity for the operator to be installed.
  withAffinity(affinity): { affinity: affinity },
  // Affinity for the operator to be installed.
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Annotations to be added to all other resources.
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Annotations to be added to all other resources.
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Operator configuration.
  withConfig(config): { config: config },
  // Operator configuration.
  //
  // **Note:** This function merges passed data with existing values
  withConfigMixin(config): { config+: config },
  // Container Security Context.
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // Container Security Context.
  //
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  withCrds(crds): { crds: crds },
  // **Note:** This function merges passed data with existing values
  withCrdsMixin(crds): { crds+: crds },
  // Default: `""`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // Global values are values that can be accessed from any chart or subchart by exactly the same name.
  withGlobal(global): { global: global },
  // Global values are values that can be accessed from any chart or subchart by exactly the same name.
  //
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Default: `false`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withMonitoring(monitoring): { monitoring: monitoring },
  // **Note:** This function merges passed data with existing values
  withMonitoringMixin(monitoring): { monitoring+: monitoring },
  // Default monitoring queries
  withMonitoringQueriesConfigMap(monitoringQueriesConfigMap): { monitoringQueriesConfigMap: monitoringQueriesConfigMap },
  // Default monitoring queries
  //
  // **Note:** This function merges passed data with existing values
  withMonitoringQueriesConfigMapMixin(monitoringQueriesConfigMap): { monitoringQueriesConfigMap+: monitoringQueriesConfigMap },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  // Nodeselector for the operator to be installed.
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Nodeselector for the operator to be installed.
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // Annotations to be added to the pod.
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations to be added to the pod.
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Pod disruption budget for the operator. Exactly one of `minAvailable` or
  // `maxUnavailable` must be set when enabled. This does not configure the
  // disruption budgets managed by CloudNativePG for database clusters.
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // Pod disruption budget for the operator. Exactly one of `minAvailable` or
  // `maxUnavailable` must be set when enabled. This does not configure the
  // disruption budgets managed by CloudNativePG for database clusters.
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // Labels to be added to the pod.
  withPodLabels(podLabels): { podLabels: podLabels },
  // Labels to be added to the pod.
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // Security Context for the whole pod.
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // Security Context for the whole pod.
  //
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // Priority indicates the importance of a Pod relative to other Pods.
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  withScratchData(scratchData): { scratchData: scratchData },
  // **Note:** This function merges passed data with existing values
  withScratchDataMixin(scratchData): { scratchData+: scratchData },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Tolerations for the operator to be installed.
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for the operator to be installed.
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology Spread Constraints for the operator to be installed.
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Topology Spread Constraints for the operator to be installed.
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Update strategy for the operator.
  // ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // Update strategy for the operator.
  // ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy
  //
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
  // The webhook configuration.
  withWebhook(webhook): { webhook: webhook },
  // The webhook configuration.
  //
  // **Note:** This function merges passed data with existing values
  withWebhookMixin(webhook): { webhook+: webhook },
}
