<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('About & Contact') }}
        </h2>
    </x-slot>

    <div class="bg-gray-100">

        <div class="container mx-auto py-12 px-6">
            <h2 class="text-3xl font-bold text-center mb-6">Need Help? <span class="text-blue-600">Contact Us</span></h2>

            <div class="grid md:grid-cols-2 gap-6 bg-white p-8 rounded-lg shadow-md items-stretch">
                <!-- Kolom Kiri -->
                <div class="flex flex-col justify-between">
                    <div>
                        <div class="mb-6">
                            <h3 class="font-bold text-lg">Alamat</h3>
                            <p>Jl. Dr. Wahidin Sudirohusodo No.5-25, Kotabaru, Kec. Gondokusuman, Kota Yogyakarta, Daerah Istimewa Yogyakarta 55224</p>
                        </div>
                        <div class="mb-6">
                            <h3 class="font-bold text-lg">Kontak</h3>
                            <a href="wa.me/6281391607395">+62 813-9160-7395</a>
                        </div>
                        <div class="mb-6">
                            <h3 class="font-bold text-lg">Email</h3>
                            <p>pmb@staff.ukdw.ac.id</p>
                        </div>
                    </div>
                    <div>
                        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d18808.1188377821!2d110.37298077641408!3d-7.784083760571995!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x2e7a5828f6fb7ef7%3A0xb710cc588f40770e!2sUniversitas%20Kristen%20Duta%20Wacana%20Yogyakarta%20(UKDW%20Yogyakarta)!5e1!3m2!1sen!2sid!4v1796399631137!5m2!1sen!2sid" width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="strict-origin-when-cross-origin"></iframe>
                    </div>
                </div>

                <!-- Kolom Kanan (Formulir) -->
                <div class="h-full">
                    <form class="space-y-4 flex flex-col h-full">
                        <div class="grid grid-cols-2 gap-4">
                            <input type="text" placeholder="Your Name" class="w-full p-3 border rounded-lg">
                            <input type="email" placeholder="Your Email" class="w-full p-3 border rounded-lg">
                        </div>
                        <input type="text" placeholder="Subject" class="w-full p-3 border rounded-lg">
                        <textarea placeholder="Message" class="w-full p-3 border rounded-lg flex-grow"></textarea>
                        <button
                            class="bg-blue-600 text-white px-6 py-3 rounded-lg w-full font-bold hover:bg-blue-700 mt-auto">Send
                            Message</button>
                    </form>
                </div>
            </div>
        </div>

    </div>
</x-app-layout>
