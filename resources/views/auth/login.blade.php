<x-guest-layout>
    <x-auth-session-status class="mb-4" :status="session('status')" />

    <div class="mb-6 text-center">
        <h2 class="text-2xl font-bold text-gray-800">E-Voting SMK 15</h2>
        <p class="text-sm text-gray-600">Silahkan masuk menggunakan NISN</p>
    </div>

    <form method="POST" action="{{ route('login') }}">
        @csrf

        <div>
            <x-input-label for="nis" :value="__('Nomor Induk Siswa (NISN)')" />
            
            <x-text-input id="nis" class="block mt-1 w-full" 
                            type="text" 
                            name="nis" 
                            :value="old('nis')" 
                            placeholder="Contoh: 0101334284"
                            required autofocus />

            <x-input-error :messages="$errors->get('nis')" class="mt-2" />
        </div>

        <div class="mt-4">
            <x-input-label for="password" :value="__('Password')" />

            <x-text-input id="password" class="block mt-1 w-full"
                            type="password"
                            name="password"
                            placeholder="smk15"
                            required autocomplete="current-password" />

            <x-input-error :messages="$errors->get('password')" class="mt-2" />
        </div>

        <div class="block mt-4">
            <label for="remember_me" class="inline-flex items-center">
                <input id="remember_me" type="checkbox" class="rounded border-gray-300 text-indigo-600 shadow-sm focus:ring-indigo-500" name="remember">
                <span class="ms-2 text-sm text-gray-600">{{ __('Ingat saya') }}</span>
            </label>
        </div>

        <div class="flex items-center justify-end mt-4">
            <x-primary-button class="ms-3 w-full justify-center py-3">
                {{ __('MASUK KE VOTING') }}
            </x-primary-button>
        </div>
    </form>
</x-guest-layout>