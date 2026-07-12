#!/bin/bash
set -e

echo "🚀 Starting Deployment..."

# Check if .env exists
if [ ! -f .env ]; then
    echo "❌ .env file not found. Copying .env.example..."
    cp .env.example .env
    echo "⚠️  Please update your .env file with production values and run: php artisan key:generate"
fi

# Install dependencies
echo "📦 Installing Composer dependencies..."
composer install --no-dev --optimize-autoloader

# Build assets
if [ -f "package.json" ]; then
    echo "🌐 Building frontend assets..."
    npm install
    npm run build
fi

# Clear and Cache config/routes
echo "⚡ Optimizing Laravel..."
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan event:cache

# Run migrations
echo "🗄️ Running database migrations..."
php artisan migrate --force

# Create storage link if not exists
if [ ! -L public/storage ]; then
    echo "🔗 Creating storage link..."
    php artisan storage:link
fi

# Set permissions (adjust according to your server user, e.g., www-data)
# echo "🔐 Setting permissions..."
# chown -R www-data:www-data storage bootstrap/cache
# chmod -R 775 storage bootstrap/cache

echo "✅ Deployment finished successfully!"
