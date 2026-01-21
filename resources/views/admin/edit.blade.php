<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Edit Data Kandidat') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-4xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg p-8">

                <h3 class="text-lg font-bold mb-6 text-gray-700 border-b pb-2">Formulir Perubahan Data</h3>

                @if ($errors->any())
                    <div class="mb-6 bg-red-50 border-l-4 border-red-500 text-red-700 p-4 rounded">
                        <p class="font-bold">Oops! Ada kesalahan:</p>
                        <ul class="list-disc ml-5 mt-1">
                            @foreach ($errors->all() as $error)
                                <li>{{ $error }}</li>
                            @endforeach
                        </ul>
                    </div>
                @endif

                <form action="{{ route('admin.kandidat.update', $candidate->id) }}" method="POST" enctype="multipart/form-data">
                    @csrf
                    @method('PUT') 

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div>
                            <div class="mb-4">
                                <label class="block text-gray-700 text-sm font-bold mb-2">No. Urut</label>
                                <input type="text" name="no_urut" value="{{ old('no_urut', $candidate->no_urut) }}" class="w-full border-gray-300 rounded-md shadow-sm focus:border-indigo-500 focus:ring focus:ring-indigo-200">
                            </div>

                            <div class="mb-4">
                                <label class="block text-gray-700 text-sm font-bold mb-2">Nama Kandidat</label>
                                <input type="text" name="nama" value="{{ old('nama', $candidate->nama) }}" class="w-full border-gray-300 rounded-md shadow-sm focus:border-indigo-500 focus:ring focus:ring-indigo-200">
                            </div>

                            <div class="mb-4">
                                <label class="block text-gray-700 text-sm font-bold mb-2">Visi & Misi</label>
                                <textarea name="visi_misi" rows="6" class="w-full border-gray-300 rounded-md shadow-sm focus:border-indigo-500 focus:ring focus:ring-indigo-200">{{ old('visi_misi', $candidate->visi_misi) }}</textarea>
                            </div>
                        </div>

                        <div>
                            <label class="block text-gray-700 text-sm font-bold mb-2">Foto Kandidat</label>
                            
                            <div class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center bg-gray-50">
                                @if($candidate->foto)
                                    <img src="{{ asset('storage/' . $candidate->foto) }}" class="mx-auto h-40 w-40 object-cover rounded-full shadow-md mb-4">
                                    <p class="text-xs text-gray-500 mb-2">Foto saat ini</p>
                                @else
                                    <div class="mx-auto h-40 w-40 bg-gray-200 rounded-full flex items-center justify-center mb-4">
                                        <span class="text-gray-400">Belum ada foto</span>
                                    </div>
                                @endif

                                <input type="file" name="foto" class="block w-full text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded-full file:border-0 file:text-sm file:font-semibold file:bg-blue-50 file:text-blue-700 hover:file:bg-blue-100">
                                <p class="text-xs text-gray-400 mt-2">Format: JPG, PNG. Max: 2MB.</p>
                            </div>
                        </div>
                    </div>

                    <div class="flex items-center justify-end mt-8 pt-4 border-t">
                        <a href="{{ route('admin.dashboard') }}" class="text-gray-500 hover:text-gray-700 mr-6 font-semibold">Batal</a>
                        <button type="submit" class="bg-blue-600 hover:bg-blue-700 text-white font-bold py-2 px-8 rounded shadow-lg transform transition hover:scale-105">
                            SIMPAN PERUBAHAN
                        </button>
                    </div>
                </form>

            </div>
        </div>
    </div>
</x-app-layout>