# go-getting-started-gateway-api

A sample Go application demonstrating how to use [Kubernetes Gateway API](https://gateway-api.sigs.k8s.io/) `HTTPRoute` objects instead of traditional `Ingress` resources, deployed and developed with [Okteto](https://okteto.com).

## About this sample

This repository showcases:

- A simple Go HTTP server built with a multi-stage Dockerfile using Go 1.25
- An Okteto manifest with a `build` section so the image is built by Okteto and referenced via the `OKTETO_BUILD_*` environment variable
- A Kubernetes manifest using an `HTTPRoute` (Gateway API) instead of an `Ingress`

## HTTPRoute and parentRefs

The `HTTPRoute` object in [`k8s.yml`](./k8s.yml) intentionally **omits the `parentRefs` field**.

This is designed to run in an Okteto instance where the Helm setting `endpoints.dev.gatewayAPI.gateway.force` is set to `true`. When that setting is enabled, Okteto automatically injects the required `parentRef` pointing to the cluster's gateway, so you don't need to specify it manually.

If `endpoints.dev.gatewayAPI.gateway.force` is `false` (the default), you must add the `parentRefs` field explicitly to your `HTTPRoute`:

```yaml
parentRefs:
  - kind: Gateway
    name: <GATEWAY_NAME>
    namespace: <GATEWAY_NAMESPACE>
    group: gateway.networking.k8s.io
```

For **BYOC (Bring Your Own Cloud)** Okteto instances, the gateway name is `app` and the namespace is `okteto`:

```yaml
parentRefs:
  - kind: Gateway
    name: app
    namespace: okteto
    group: gateway.networking.k8s.io
```

## Deploy to Okteto

```bash
okteto deploy
```
