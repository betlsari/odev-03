<?php

use Illuminate\Support\Facades\Route;

Route::view('/', 'anasayfa');
Route::view('/hakkinda', 'hakkinda');

Route::get('/api/ipucu', function () {
    $ipuclari = config('ipuclari');

    return response()->json([
        'ipucu' => $ipuclari[array_rand($ipuclari)],
        'platform' => 'GCP Compute Engine (Laravel)',
        'zaman' => now()->toIso8601String(),
    ]);
});
