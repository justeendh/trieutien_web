-- LOCAL DOCKER ONLY: sets the password of the existing admin "justeendh" to "justeendh" (password_hash).
-- Do not import this on the live site.
UPDATE hd_users SET PASSWORD = '$2y$10$JeZR07ilaRp0Z9NCCpuUnewCcPPAIQTX8TDVQec96gz8GDJ/Kx3BK', IS_ADMIN = 1 WHERE USERNAME = 'justeendh';
