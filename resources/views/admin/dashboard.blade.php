<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Dashboard Admin - Hasil Live Voting') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-8xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg p-6">
                
                @if(session('success'))
                <div class="mb-4 bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative">
                    <strong class="font-bold">Sukses!</strong>
                    <span class="block sm:inline">{{ session('success') }}</span>
                </div>
                @endif

                <div class="mb-8 text-center">
                    <h3 class="text-3xl font-bold text-gray-900">Real Count Perolehan Suara</h3>
                    <p class="text-gray-500 mt-2">Data diperbarui secara otomatis setiap 10 detik.</p>
                </div>

                <div class="grid grid-cols-1 xl:grid-cols-3 gap-8">
                    <div class="xl:col-span-2 bg-gray-50 p-4 rounded-xl shadow-inner border border-gray-100">
                        <h4 class="text-lg font-semibold mb-4 text-center text-gray-700">Grafik Visual</h4>
                        <div class="w-full" style="height: 400px;">
                            <canvas id="voteChart"></canvas>
                        </div>
                    </div>

                    <div class="xl:col-span-1">
                         <h4 class="text-lg font-semibold mb-4 text-gray-700">Detail Kandidat</h4>
                        <div class="overflow-x-auto bg-white rounded-xl shadow-sm border border-gray-200">
                            <table class="min-w-full align-middle">
                                <thead class="bg-gray-800 text-white">
                                    <tr>
                                        <th class="py-3 px-3 text-center text-xs uppercase font-semibold">No</th>
                                        <th class="py-3 px-3 text-center text-xs uppercase font-semibold">Kandidat</th>
                                        <th class="py-3 px-3 text-center text-xs uppercase font-semibold">Suara</th>
                                        <th class="py-3 px-3 text-center text-xs uppercase font-semibold">Aksi</th>
                                    </tr>
                                </thead>
                                <tbody class="divide-y divide-gray-200">
                                    @foreach($candidates as $c)
                                    <tr class="hover:bg-gray-50">
                                        <td class="py-4 px-3 text-center font-bold text-gray-700">{{ $c->no_urut }}</td>
                                        
                                        <td class="py-4 px-3">
                                            <div class="flex flex-col items-center justify-center text-center">
                                                <div class="h-16 w-16 bg-gray-200 rounded-full overflow-hidden shadow-sm mb-2">
                                                    @if($c->foto)
                                                        <img src="{{ asset('storage/' . $c->foto) }}" class="h-full w-full object-cover">
                                                    @else
                                                        <span class="text-gray-400 text-xs flex h-full items-center justify-center">Foto</span>
                                                    @endif
                                                </div>
                                                <div class="font-bold text-sm text-gray-900">{{ $c->nama }}</div>
                                            </div>
                                        </td>
                                        
                                        <td class="py-4 px-3 text-center">
                                            <span class="text-2xl font-bold text-blue-600">{{ $c->votes_count }}</span>
                                        </td>

                                        <td class="py-4 px-3 text-center">
                                            <a href="{{ route('admin.kandidat.edit', $c->id) }}" class="inline-block bg-yellow-400 hover:bg-yellow-500 text-white text-xs font-bold py-2 px-3 rounded shadow transition duration-200">
                                                Edit
                                            </a>
                                        </td>
                                    </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        const labels = @json($candidates->pluck('nama'));
        const data = @json($candidates->pluck('votes_count'));
        const ctx = document.getElementById('voteChart').getContext('2d');
        const voteChart = new Chart(ctx, {
            type: 'bar',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Perolehan Suara',
                    data: data,
                    backgroundColor: 'rgba(54, 162, 235, 0.7)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: { y: { beginAtZero: true, ticks: { stepSize: 1 } } }
            }
        });
        setTimeout(function(){ location.reload(); }, 10000);
    </script>
</x-app-layout>