# Deploy to Dockhold

Flisk CLI builds your local stack. It does not deploy it. This guide shows how to run the `orders-api` app you built with `flisk` on Dockhold.

Official site: https://dockhold.eu/

## Ask an AI to do it

Open one of these with the prompt already filled in:

- [Grok](https://grok.com/?q=Deploy%20the%20app%20I%20built%20with%20the%20Flisk%20CLI%20to%20Dockhold.%20Read%20the%20guide%20at%20https%3A%2F%2Fgithub.com%2Fflisk-sh%2Fflisk-cli-starter%2Fblob%2Fmain%2Fdocs%2Fdeploy%2Fdockhold.md%20and%20walk%20me%20through%20it%20step%20by%20step.)
- [Claude](https://claude.ai/new?q=Deploy%20the%20app%20I%20built%20with%20the%20Flisk%20CLI%20to%20Dockhold.%20Read%20the%20guide%20at%20https%3A%2F%2Fgithub.com%2Fflisk-sh%2Fflisk-cli-starter%2Fblob%2Fmain%2Fdocs%2Fdeploy%2Fdockhold.md%20and%20walk%20me%20through%20it%20step%20by%20step.)
- [ChatGPT](https://chatgpt.com/?q=Deploy%20the%20app%20I%20built%20with%20the%20Flisk%20CLI%20to%20Dockhold.%20Read%20the%20guide%20at%20https%3A%2F%2Fgithub.com%2Fflisk-sh%2Fflisk-cli-starter%2Fblob%2Fmain%2Fdocs%2Fdeploy%2Fdockhold.md%20and%20walk%20me%20through%20it%20step%20by%20step.)

Prompt: _Deploy the app I built with the Flisk CLI to Dockhold. Read the guide at https://github.com/flisk-sh/flisk-cli-starter/blob/main/docs/deploy/dockhold.md and walk me through it step by step._

## 1. Build the app locally

```bash
npm install -g @flisk-sh/flisk@1.3.190
mkdir shop && cd shop
flisk project --yes
flisk resource orders-api --type backend --stack shop --yes
flisk up shop --dry-run
flisk up shop
```

Check the service locally at the URL that `flisk up` prints (for example `http://localhost:<port>/health`).

## 2. Create the target on Dockhold

Install the Dockhold CLI and sign in following the Dockhold documentation: https://dockhold.eu/docs/concepts/deploy-from-your-computer

## 3. Ship the app

Deploy the generated `orders-api` service straight from its folder (`services/shop/orders-api`), passing any environment variables your service needs.

## 4. Check it

Call the health endpoint on your live Dockhold URL:

```bash
curl https://<your-dockhold-url>/health
```

Production setup (TLS, secrets, backups) is up to you. Flisk does not manage it.
