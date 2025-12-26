-- ============================================================================
-- Add Arabic Language Support to Services Table
-- ============================================================================
-- This script adds Arabic columns and populates them with Arabic translations
-- of all existing services.
-- 
-- Run this in the Supabase SQL Editor:
-- 1. Go to https://app.supabase.com
-- 2. Open your project
-- 3. Click "SQL Editor" in the left sidebar
-- 4. Click "New Query"
-- 5. Paste this entire script
-- 6. Click "Run"
-- ============================================================================

-- Step 1: Add Arabic columns to services table
ALTER TABLE services
ADD COLUMN IF NOT EXISTS name_ar VARCHAR(255),
ADD COLUMN IF NOT EXISTS description_ar TEXT;

-- Step 2: Update all services with Arabic translations
-- Update service 1: General House Cleaning
UPDATE services 
SET name_ar = 'تنظيف المنزل العام',
    description_ar = 'خدمة تنظيف شاملة للمنزل تشمل جميع الغرف والأرضيات والأسطح'
WHERE name = 'General House Cleaning';

-- Update service 2: Deep Cleaning
UPDATE services 
SET name_ar = 'التنظيف العميق',
    description_ar = 'تنظيف متعمق شامل يصل إلى كل الزوايا والأماكن الصعبة الوصول'
WHERE name = 'Deep Cleaning';

-- Update service 3: Kitchen Cleaning
UPDATE services 
SET name_ar = 'تنظيف المطبخ',
    description_ar = 'تنظيف متخصص للمطبخ شامل الأجهزة والرفوف والأرضيات'
WHERE name = 'Kitchen Cleaning';

-- Update service 4: Bathroom Cleaning
UPDATE services 
SET name_ar = 'تنظيف الحمام',
    description_ar = 'تنظيف كامل للحمام شامل الأرضيات والجدران والمرايا والأجهزة'
WHERE name = 'Bathroom Cleaning';

-- Update service 5: Window Cleaning
UPDATE services 
SET name_ar = 'تنظيف النوافذ',
    description_ar = 'تنظيف احترافي للنوافذ والزجاج من الداخل والخارج'
WHERE name = 'Window Cleaning';

-- Update service 6: Carpet Cleaning
UPDATE services 
SET name_ar = 'تنظيف السجاد',
    description_ar = 'تنظيف عميق للسجاد والموكيت باستخدام أحدث التقنيات'
WHERE name = 'Carpet Cleaning';

-- Update service 7: Laundry Service
UPDATE services 
SET name_ar = 'خدمة الغسيل',
    description_ar = 'تنظيف وكي الملابس مع معالجة خاصة للأقمشة الحساسة'
WHERE name = 'Laundry Service';

-- Update service 8: Furniture Cleaning
UPDATE services 
SET name_ar = 'تنظيف الأثاث',
    description_ar = 'تنظيف احترافي للأثاث والمفروشات مع الحفاظ على جودتها'
WHERE name = 'Furniture Cleaning';

-- Update service 9: Post Construction Cleaning
UPDATE services 
SET name_ar = 'تنظيف بعد البناء',
    description_ar = 'تنظيف شامل للمكان من الغبار والحطام بعد أعمال البناء'
WHERE name = 'Post Construction Cleaning';

-- Update service 10: Commercial Cleaning
UPDATE services 
SET name_ar = 'التنظيف التجاري',
    description_ar = 'خدمات تنظيف احترافية للمكاتب والمحلات والمساحات التجارية'
WHERE name = 'Commercial Cleaning';

-- Step 3: Verify the updates
-- Run this to see the updated services with Arabic translations:
SELECT id, name, name_ar, description, description_ar 
FROM services 
ORDER BY created_at;

-- ============================================================================
-- Notes:
-- - All Arabic translations are now in the database
-- - The Flutter app will automatically detect the language preference
-- - When Arabic is selected, the app will display name_ar and description_ar
-- - When English is selected, the app will display name and description
-- ============================================================================
