# Ortho Case Sheet

Online orthodontic case sheet: patients, visits & payments, exam, ceph, diagnosis/plan, photos, statistics.

- Hosted with GitHub Pages; data lives in Supabase (Frankfurt) behind login with row-level security.
- `supabase-setup.sql` — database + private photo bucket setup (already applied).
- The publishable key in `index.html` is safe to be public; it can only read data for a logged-in owner.
- No patient data is stored in this repository.
