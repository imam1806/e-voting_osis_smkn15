<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Candidate;
use Illuminate\Support\Facades\Storage; // Wajib ada untuk hapus foto lama

class AdminController extends Controller
{
    // Halaman Dashboard Utama
    public function index()
    {
        $candidates = Candidate::withCount('votes')->get();
        return view('admin.dashboard', compact('candidates'));
    }

    // Halaman Form Edit
    public function edit($id)
    {
        $candidate = Candidate::findOrFail($id);
        return view('admin.edit', compact('candidate'));
    }

    // Proses Simpan Update
    public function update(Request $request, $id)
    {
        $candidate = Candidate::findOrFail($id);

        // 1. Validasi Input
        $request->validate([
            'nama' => 'required|string|max:255',
            'no_urut' => 'required|string',
            'visi_misi' => 'required|string',
            'foto' => 'nullable|image|mimes:jpeg,png,jpg|max:2048', // Max 2MB
        ]);

        // 2. Siapkan data update dasar
        $data = [
            'nama' => $request->nama,
            'no_urut' => $request->no_urut,
            'visi_misi' => $request->visi_misi,
        ];

        // 3. Cek apakah ada upload foto baru?
        if ($request->hasFile('foto')) {
            // Hapus foto lama jika ada di server
            if ($candidate->foto && Storage::disk('public')->exists($candidate->foto)) {
                Storage::disk('public')->delete($candidate->foto);
            }

            // Upload foto baru
            $path = $request->file('foto')->store('candidates', 'public');
            $data['foto'] = $path;
        }

        // 4. Update Database
        $candidate->update($data);

        return redirect()->route('admin.dashboard')->with('success', 'Data kandidat berhasil diperbarui!');
    }
}