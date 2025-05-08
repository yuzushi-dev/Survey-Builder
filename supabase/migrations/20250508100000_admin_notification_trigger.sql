
-- This SQL file will be executed when you deploy or build your project
-- It creates a trigger to send admin notifications when a new profile is created with 'pending' status

-- Function to call the Edge Function that notifies admins
CREATE OR REPLACE FUNCTION public.notify_admin_on_pending_profile()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_email TEXT;
  v_name TEXT;
BEGIN
  -- Only trigger for 'pending' status profiles
  IF NEW.status = 'pending' THEN
    -- Get the user's email
    SELECT email INTO v_email FROM auth.users WHERE id = NEW.id;
    
    -- Get user's name
    v_name := NEW.full_name;
    
    -- Make HTTP request to edge function
    -- This is done asynchronously, so it won't block the transaction
    PERFORM
      net.http_post(
        url:= concat('https://gtzcjxzllsrtaieopsgc.supabase.co/functions/v1/notify-admin'),
        headers:= '{"Content-Type": "application/json"}'::jsonb,
        body:= json_build_object(
          'userId', NEW.id,
          'userEmail', v_email,
          'userName', v_name
        )::text
      );
      
    -- Log the notification attempt
    RAISE NOTICE 'Admin notification triggered for user % (%)', NEW.id, v_email;
  END IF;
  
  RETURN NULL;
END;
$$;

-- Create trigger that runs AFTER a profile is inserted or updated
CREATE OR REPLACE TRIGGER trigger_notify_admin_on_pending_profile
  AFTER INSERT OR UPDATE OF status ON public.profiles
  FOR EACH ROW
  WHEN (NEW.status = 'pending')
  EXECUTE FUNCTION public.notify_admin_on_pending_profile();

-- Enable the pg_net extension if not already enabled (needed for HTTP calls)
CREATE EXTENSION IF NOT EXISTS pg_net;
