<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Vote extends Model
{
    use HasFactory;

    // Tambahkan baris ini untuk mengizinkan semua kolom diisi
    protected $guarded = []; 
    
    // Atau bisa juga pakai $fillable seperti saran errornya:
    // protected $fillable = ['user_id', 'candidate_id'];
}