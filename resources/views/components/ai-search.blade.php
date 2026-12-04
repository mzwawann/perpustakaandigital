<div class="mx-auto my-8 w-full max-w-7xl px-4 sm:px-6 lg:px-8">
    <h2 class="mb-4">Cari rekomendasi buku dengan AI</h2>
    <form id="aiSearchForm">
        @csrf

        <div class="flex flex-col gap-3 sm:flex-row">
            <input
                type="text"
                id="aiSearchInput"
                name="query"
                placeholder="Contoh: Carikan buku sejarah tahun 45..."
                autocomplete="off"
                required
                class="min-w-0 flex-1 rounded-xl border border-gray-300 bg-white px-4 py-3 text-sm text-gray-900 shadow-sm outline-none transition placeholder:text-gray-400 focus:border-blue-500 focus:ring-2 focus:ring-blue-200"
            >

            <button
                type="submit"
                id="aiSearchButton"
                class="rounded-xl bg-blue-600 px-6 py-3 text-sm font-semibold text-white shadow-sm transition hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-400 focus:ring-offset-2 disabled:cursor-not-allowed disabled:bg-gray-400"
            >
                Cari dengan AI
            </button>
        </div>
    </form>

    <div
        id="aiSearchMessage"
        class="mt-4 text-sm text-gray-600"
        aria-live="polite"
    ></div>

    <div
        id="aiSearchResults"
        class="mt-5 grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4"
    ></div>
</div>

<script>
    document.getElementById('aiSearchForm').addEventListener('submit', async function(e) {
        e.preventDefault();

        const input = document.getElementById('aiSearchInput');
        const button = document.getElementById('aiSearchButton');
        const message = document.getElementById('aiSearchMessage');
        const results = document.getElementById('aiSearchResults');

        const query = input.value.trim();

        if (!query) {
            message.textContent = 'Masukkan kata kunci pencarian.';
            return;
        }

        button.disabled = true;
        button.textContent = 'Mencari...';

        message.textContent = 'AI sedang mencari buku yang sesuai...';
        results.innerHTML = '';

        try {
            const response = await fetch("{{ route('ai.search') }}", {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Accept': 'application/json',
                    'X-CSRF-TOKEN': document.querySelector('input[name="_token"]').value
                },
                body: JSON.stringify({
                    query: query
                })
            });

            const data = await response.json();

            if (!response.ok) {
                // Cek jika user belum login (HTTP 401)
                if (response.status === 401) {
                    message.innerHTML = 'Silakan <a href="{{ route('login') }}" class="font-semibold text-blue-600 underline hover:text-blue-800">login terlebih dahulu</a> untuk menggunakan pencarian AI.';
                    return;
                }
                throw new Error(data.message || 'Pencarian gagal.');
            }

            message.textContent = data.message || 'Hasil pencarian:';

            if (!data.results || data.results.length === 0) {
                message.textContent = 'Tidak ditemukan buku yang sesuai.';
                return;
            }

            data.results.forEach(book => {
                const card = document.createElement('div');

                card.className =
                    'rounded-xl border border-gray-200 bg-white p-5 shadow-sm transition hover:-translate-y-1 hover:shadow-md';

                const title = document.createElement('h3');
                title.className = 'mb-3 text-base font-bold text-gray-900';
                title.textContent = book.judul_buku || 'Tanpa judul';

                const author = document.createElement('p');
                author.className = 'mb-2 text-sm text-gray-600';
                author.textContent = 'Penulis: ' + (book.penulis || '-');

                const category = document.createElement('p');
                category.className = 'mb-2 text-sm text-gray-600';
                category.textContent = 'Kategori: ' + (book.category_name || '-');

                const year = document.createElement('p');
                year.className = 'text-sm text-gray-600';
                year.textContent = 'Tahun: ' + (book.tahun_terbit || '-');

                card.append(title, author, category, year);
                results.appendChild(card);

                const link = document.createElement('a');

                link.href = `/bukus.buku/${encodeURIComponent(book.id)}`;
                link.textContent = 'Lihat Detail Buku';

                link.className = 'mt-4 inline-flex items-center rounded-lg bg-blue-600 px-4 py-2 text-sm font-semibold text-white hover:bg-blue-700 transition';

                card.appendChild(link);
            });

        } catch (error) {
            message.textContent = error.message;
        } finally {
            button.disabled = false;
            button.textContent = 'Cari dengan AI';
        }
    });
</script>