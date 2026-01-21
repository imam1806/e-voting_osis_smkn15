<?php

use App\Http\Controllers\ProfileController;
use App\Http\Controllers\VoteController;
use App\Http\Controllers\AdminController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return redirect()->route('login');
});

// Grup Auth (Harus Login Dulu)
Route::middleware(['auth', 'verified'])->group(function () {
    
    // === ROUTE UNTUK SISWA (USER) ===
    Route::get('/dashboard', [VoteController::class, 'index'])->name('dashboard');
    Route::post('/vote', [VoteController::class, 'store'])->name('vote.store');

    // === ROUTE UNTUK ADMIN ===
    Route::middleware(['admin'])->group(function () {
        // Dashboard Admin
        Route::get('/admin', [AdminController::class, 'index'])->name('admin.dashboard');
        
        // Fitur Edit Kandidat
        Route::get('/admin/kandidat/{id}/edit', [AdminController::class, 'edit'])->name('admin.kandidat.edit');
        Route::put('/admin/kandidat/{id}', [AdminController::class, 'update'])->name('admin.kandidat.update');
    });

    // Profile (Bawaan Breeze)
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__.'/auth.php';