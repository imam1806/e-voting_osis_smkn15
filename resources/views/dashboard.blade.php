<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight text-center">
            {{ __('Pilih Ketua OSIS SMK Negeri 15') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            
            <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                @foreach($candidates as $c)
                <div class="bg-white overflow-hidden shadow-lg sm:rounded-2xl p-6 text-center border border-gray-100 flex flex-col justify-between">
                    <div>
                        <div class="inline-block bg-blue-100 text-blue-800 text-xs font-bold px-3 py-1 rounded-full mb-4 uppercase tracking-widest">
                            No. Urut {{ $c->no_urut }}
                        </div>

                        <div class="h-48 w-48 bg-gray-100 mx-auto mb-6 rounded-full flex items-center justify-center overflow-hidden border-4 border-white shadow-md">
                            @if($c->foto)
                                <img src="{{ asset('storage/' . $c->foto) }}" alt="{{ $c->nama }}" class="h-full w-full object-cover">
                            @else
                                <svg class="h-20 w-20 text-gray-300" fill="currentColor" viewBox="0 0 24 24">
                                    <path d="M24 20.993V24H0v-2.996A14.977 14.977 0 0112.004 15c4.904 0 9.26 2.354 11.996 5.993zM16.002 8.999a4 4 0 11-8 0 4 4 0 018 0z" />
                                </svg>
                            @endif
                        </div>

                        <h4 class="text-2xl font-extrabold text-gray-900 mb-2 uppercase">{{ $c->nama }}</h4>
                        <div class="bg-gray-50 rounded-xl p-4 mb-6 italic text-gray-600 text-sm leading-relaxed">
                            "{{ $c->visi_misi }}"
                        </div>
                    </div>
                    
                    <form action="{{ route('vote.store') }}" method="POST">
                        @csrf
                        <input type="hidden" name="candidate_id" value="{{ $c->id }}">
                        <button onclick="return confirm('Apakah Anda yakin ingin memilih {{ $c->nama }}? Pilihan tidak dapat diubah kembali.')" 
                                class="bg-blue-600 hover:bg-blue-800 text-white font-black py-3 px-6 rounded-xl w-full transition duration-300 transform hover:scale-105 shadow-md uppercase tracking-wider">
                            VOTE SEKARANG
                        </button>
                    </form>
                </div>
                @endforeach
            </div>

        </div>
    </div>
</x-app-layout>