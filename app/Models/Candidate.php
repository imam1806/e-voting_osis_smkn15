<?php

namespace App\Models; // Namespace baru L11 ada 'Models'
use Illuminate\Database\Eloquent\Model;

class Candidate extends Model
{
    protected $guarded = []; // Biar bisa mass assignment semua kolom

    public function votes()
    {
        return $this->hasMany(Vote::class);
    }
}
