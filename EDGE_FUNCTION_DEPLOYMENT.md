# Deploying the Delete User Edge Function

## Prerequisites
- Supabase CLI installed (`npm install -g supabase`)
- Logged into Supabase CLI (`supabase login`)

## Deployment Steps

1. **Deploy the Edge Function:**
   ```bash
   supabase functions deploy delete-user
   ```

2. **Verify Deployment:**
   ```bash
   supabase functions list
   ```

3. **Test the Function (optional):**
   ```bash
   supabase functions invoke delete-user \
     --body '{"userId":"your-user-id-here"}'
   ```

## How It Works

The Edge Function:
- ✅ Accepts POST requests with `userId` in the body
- ✅ Uses the **service role key** (not exposed in Flutter client)
- ✅ Deletes the user profile record from `user_profiles` table
- ✅ Deletes the auth user completely using Supabase Admin API
- ✅ Returns success/error response to the Flutter app

## Security

- The Edge Function runs on Supabase servers with full admin privileges
- The Flutter client calls this function via HTTPS
- The service role key is kept secure on Supabase servers, not exposed in the app
- Only authenticated users can call the function (can add RLS if needed)

## Troubleshooting

If you see authentication errors:
1. Ensure the user is authenticated before calling deletion
2. Check that your Supabase project has the function deployed
3. Verify the function name is exactly `delete-user`

If deletion fails:
1. Check Supabase logs for errors
2. Ensure the user_profiles table exists with the correct schema
3. Verify the userId format matches what's in your database
