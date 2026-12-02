# Skill Config

Account-specific values for `token-session-kickstart`. The skill reads this file and fills in anything still set to `REPLACE_ME` the first time it runs, so it never has to ask twice.

## Cloud environment

The environment ID of the cloud environment the kickstart routine runs in. Find it on your Default environment at claude.ai/code.

```
ENVIRONMENT_ID = REPLACE_ME
```

## Kickstart model

The cheapest model ID your plan can run in a remote session. The kickstart sends one short message, so the smallest current Haiku model is the usual choice. Check the current model list when you set this; dated model IDs are retired over time.

```
KICKSTART_MODEL = REPLACE_ME
```
