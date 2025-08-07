id -u
id -g
composer -v
composer install
cp .env.example .env
exit
php artisan make:controller ContactController
php artisan key:generate
php artisan make:migration create_contacts_table
php artisan migrate
php artisan make:model Contact
php artisan make:request ContactRequest
pecl install xdebug
