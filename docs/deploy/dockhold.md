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

1. Ensure Node.js 18 or newer is installed (`node --version`).
2. Authenticate with Dockhold (see https://dockhold.eu/docs/concepts/deploy-from-your-computer):

```bash
npx dockhold login
```

## 3. Ship the app

1. Deploy the generated `orders-api` service from its folder:

```bash
cd services/shop/orders-api
npx dockhold deploy
```

2. Dockhold detects the stack, uploads `services/shop/orders-api` (local `.env` files are not uploaded), builds the image, and prints the live HTTPS URL for the deployment.
3. Add any required runtime environment variables in Dockhold if your service expects them, then re-run `npx dockhold deploy` to ship updates.

## 4. Check it

Call `/health` on the HTTPS URL printed by `npx dockhold deploy`:

```bash
curl https://<your-dockhold-url>/health
```

Production setup (TLS, secrets, backups) is up to you. Flisk does not manage it.
