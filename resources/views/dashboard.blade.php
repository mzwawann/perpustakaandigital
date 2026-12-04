<x-app-layout>

    <section id="hero" class="relative bg-cover bg-center pt-16 pb-4">
        <div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8 lg:text-left">
            <h1 class="text-6xl font-bold lg:text-8xl">
                Welcome to <span class="text-blue-700">PerpusKu</span>
            </h1>
        </div>
    </section>

    @include('components.ai-search')

    <section class="mx-auto flex max-w-7xl flex-col items-center px-4 py-16 sm:px-6 md:flex-row lg:px-8">
        <!-- Left: Image -->
        <div class="w-full md:w-1/2">
            <img src="images/image-1.jpeg" alt="Office" class="w-full rounded-lg shadow-md">
        </div>

        <!-- Right: Content -->
        <div class="mt-6 w-full md:mt-0 md:w-1/2 md:pl-12">
            <span class="font-semibold uppercase text-blue-500">About</span>
            <h2 class="mt-2 text-3xl font-bold text-gray-800">Find Out More <span class="text-blue-500">About Us</span>
            </h2>
            <p class="mt-4 text-gray-600">
                Voluptatem dignissimos provident quasi corporis voluptates sit assumenda.
                Lorem ipsum dolor sit amet, consectetur adipiscing elit.
            </p>

            <div class="mt-6 space-y-4">
                <div class="flex items-start">
                    <div class="rounded-lg bg-blue-100 p-3 text-blue-500">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24"
                            stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                        </svg>
                    </div>
                    <div class="ml-4">
                        <h3 class="text-lg font-semibold text-gray-800">Ullamco laboris nisi ut aliquip consequat</h3>
                        <p class="text-gray-600">Magni facilis repellendus cum excepturi praesentium libero trade.</p>
                    </div>
                </div>

                <div class="flex items-start">
                    <div class="rounded-lg bg-blue-100 p-3 text-blue-500">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24"
                            stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                        </svg>
                    </div>
                    <div class="ml-4">
                        <h3 class="text-lg font-semibold text-gray-800">Magnam soluta odio exercitationem</h3>
                        <p class="text-gray-600">Quo totam dolor ut pariatur distinctio laudantium illo direna.</p>
                    </div>
                </div>
            </div>

            <p class="mt-6 text-gray-600">
                Ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in
                voluptate velit esse cillum dolore.
            </p>
        </div>
    </section>

    <section class="mx-auto max-w-7xl px-4 py-16 text-center sm:px-6 lg:px-8">
        <h2 class="text-3xl font-bold text-gray-800">Check Our <span class="text-blue-500">Services</span></h2>

        <!-- Service Cards Grid -->
        <div class="mt-10 grid grid-cols-1 gap-8 md:grid-cols-2 lg:grid-cols-3">
            <!-- Card 1 -->
            <div class="rounded-lg bg-white p-6 shadow-md">
                <div class="flex justify-center">
                    <div class="rounded-lg bg-blue-500 p-4 text-white">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24"
                            stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M9 12h6m-6 4h6m-6-8h6m3 8a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                    </div>
                </div>
                <h3 class="mt-4 text-xl font-semibold text-gray-800">Nesciunt Mete</h3>
                <p class="mt-2 text-gray-600">Provident nihil minus qui consequatur non omnis maiores.</p>
            </div>

            <!-- Card 2 -->
            <div class="rounded-lg bg-white p-6 shadow-md">
                <div class="flex justify-center">
                    <div class="rounded-lg bg-blue-500 p-4 text-white">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24"
                            stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M9 12h6m-6 4h6m-6-8h6m3 8a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                    </div>
                </div>
                <h3 class="mt-4 text-xl font-semibold text-gray-800">Eosle Commodi</h3>
                <p class="mt-2 text-gray-600">Ut autem aut autem non a. Sint sint sit facilis nam iusto.</p>
            </div>

            <!-- Card 3 -->
            <div class="rounded-lg bg-white p-6 shadow-md">
                <div class="flex justify-center">
                    <div class="rounded-lg bg-blue-500 p-4 text-white">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24"
                            stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M9 12h6m-6 4h6m-6-8h6m3 8a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                    </div>
                </div>
                <h3 class="mt-4 text-xl font-semibold text-gray-800">Ledo Markt</h3>
                <p class="mt-2 text-gray-600">Ut excepturi voluptatem nisi sed. Quidem fuga consequatur.</p>
            </div>

            <!-- Card 4 -->
            <div class="rounded-lg bg-white p-6 shadow-md">
                <div class="flex justify-center">
                    <div class="rounded-lg bg-blue-500 p-4 text-white">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24"
                            stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M9 12h6m-6 4h6m-6-8h6m3 8a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                    </div>
                </div>
                <h3 class="mt-4 text-xl font-semibold text-gray-800">Asperiores Commodit</h3>
                <p class="mt-2 text-gray-600">Non et minus omnis sed dolor esse consequatur cupiditate.</p>
            </div>

            <!-- Card 5 -->
            <div class="rounded-lg bg-white p-6 shadow-md">
                <div class="flex justify-center">
                    <div class="rounded-lg bg-blue-500 p-4 text-white">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24"
                            stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M9 12h6m-6 4h6m-6-8h6m3 8a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                    </div>
                </div>
                <h3 class="mt-4 text-xl font-semibold text-gray-800">Velit Doloremque</h3>
                <p class="mt-2 text-gray-600">Cumque et suscipit saepe maiores autem enim facilis.</p>
            </div>

            <!-- Card 6 -->
            <div class="rounded-lg bg-white p-6 shadow-md">
                <div class="flex justify-center">
                    <div class="rounded-lg bg-blue-500 p-4 text-white">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24"
                            stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M9 12h6m-6 4h6m-6-8h6m3 8a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                    </div>
                </div>
                <h3 class="mt-4 text-xl font-semibold text-gray-800">Dolori Architecto</h3>
                <p class="mt-2 text-gray-600">Hic molestias ea quibusdam eos. Fugiat enim doloremque.</p>
            </div>
        </div>
    </section>

    <section class="mx-auto max-w-7xl px-4 py-16 text-center sm:px-6 lg:px-8">
        <h1 class="text-4xl font-bold text-gray-900">Built for the Future of Development</h1>
        <p class="mx-auto mt-2 max-w-2xl text-gray-500">
            Discover the difference our AI and Tailwind CSS features can bring to your web projects with solutions
            designed for today's coding needs.
        </p>
    </section>
</x-app-layout>