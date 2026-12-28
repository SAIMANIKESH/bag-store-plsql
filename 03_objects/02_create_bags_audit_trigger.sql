/*---------------------------------------------------------------------------------*
| Object Name : TRG_BAGS_AUDIT
| Description : Records INSERT, UPDATE, and DELETE activity on the BAGS table.
|               For updates, stores the old and new values of tracked columns.
*----------------------------------------------------------------------------------*/

-- Trigger to log changes on bags table
-- DROP TRIGGER trg_bags_audit;

CREATE OR REPLACE TRIGGER trg_bags_audit
  AFTER INSERT OR UPDATE OR DELETE ON bags
  FOR EACH ROW
-- DECLARE
--   PRAGMA autonomous_transaction; -- Allows the trigger to commit independently of the main transaction
BEGIN
  IF INSERTING THEN
    INSERT INTO bags_audit_log (
      bag_id, action_type, new_base_price, new_gst_rate, new_discount_percent
    ) VALUES (
      :NEW.bag_id, 'INSERT', :NEW.base_price, :NEW.gst_rate, :NEW.discount_percent
    );
  ELSIF UPDATING THEN
    INSERT INTO bags_audit_log (
      bag_id, action_type, old_base_price, new_base_price, old_gst_rate, 
      new_gst_rate, old_discount_percent, new_discount_percent, old_active_flag, new_active_flag
    ) VALUES (
      :OLD.bag_id, 'UPDATE',
      CASE WHEN :OLD.base_price <> :NEW.base_price THEN :OLD.base_price END, 
      CASE WHEN :OLD.base_price <> :NEW.base_price THEN :NEW.base_price END,
      CASE WHEN :OLD.gst_rate <> :NEW.gst_rate THEN :OLD.gst_rate END,
      CASE WHEN :OLD.gst_rate <> :NEW.gst_rate THEN :NEW.gst_rate END,
      CASE WHEN :OLD.discount_percent <> :NEW.discount_percent THEN :OLD.discount_percent END,
      CASE WHEN :OLD.discount_percent <> :NEW.discount_percent THEN :NEW.discount_percent END,
      CASE WHEN :OLD.active_flag <> :NEW.active_flag THEN :OLD.active_flag END,
      CASE WHEN :OLD.active_flag <> :NEW.active_flag THEN :NEW.active_flag END
    );
  ELSIF DELETING THEN
    INSERT INTO bags_audit_log (
      bag_id, action_type, old_base_price, old_gst_rate, old_discount_percent
  ) VALUES (
    :OLD.bag_id, 'DELETE', :OLD.base_price, :OLD.gst_rate, :OLD.discount_percent
  );
  END IF;

  -- COMMIT; -- Commit the audit log entry
END trg_bags_audit;
/
