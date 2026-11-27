# Local Supabase (auth for development)

Started with the Supabase CLI (`supabase start`); the backend's default `SUPABASE_URL` is this instance
(`http://127.0.0.1:54321`). Only auth is needed:

```bash
supabase start -x studio,storage-api,realtime,imgproxy,edge-runtime,logflare,vector,supavisor,postgres-meta,mailpit
supabase status -o json   # SUPABASE_PUBLISHABLE_KEY for mobile/env.json
```

Email sign-up needs no confirmation locally. Google sign-in cannot be tested against the local instance.

## Local test account (local instance only, not a real password)

- Email: `learner@linguist.test`
- Password: `Test-MZ-OqxBJrY5B`
