<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\DisasterController;

// Satu baris ini sudah otomatis mencakup:
// GET /api/disasters (index)
// POST /api/disasters (store)
// PUT /api/disasters/{id} (update)
// DELETE /api/disasters/{id} (destroy)
Route::apiResource('disasters', DisasterController::class);