<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Candidate;
use App\Models\Vote;
use Illuminate\Support\Facades\Auth;

class VoteController extends Controller
{
    public function index()
    {
        $user = Auth::user();

        // Jika admin mencoba akses halaman vote, lempar ke dashboard admin
        if ($user->role === 'admin') {
             return redirect()->route('admin.dashboard');
        }
        
        // Jika sudah vote, tampilkan halaman selesai
        if ($user->has_voted) {
            return view('vote.done'); 
        }

        $candidates = Candidate::all();
        // Pastikan Anda punya view 'dashboard.blade.php' bawaan breeze atau custom
        return view('dashboard', compact('candidates')); 
    }

    public function store(Request $request)
    {
        $user = Auth::user();
        
        // Validasi ganda
        if ($user->has_voted) {
            return redirect()->back();
        }

        Vote::create([
            'user_id' => $user->id,
            'candidate_id' => $request->candidate_id
        ]);

        // Update status user jadi sudah vote
        $user->forceFill(['has_voted' => true])->save();

        return redirect()->route('dashboard')->with('success', 'Berhasil memilih!');
    }
}