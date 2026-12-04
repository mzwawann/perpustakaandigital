<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;

class AiSearchController extends Controller
{
    public function search(Request $request)
    {
        // Validasi input pencarian pengguna
        $validated = $request->validate([
            'query' => ['required', 'string', 'min:2', 'max:250'],
        ]);

        try {
         // Menghubungkan Laravel dengan Python AI (naikkan timeout menjadi 60 detik)
         $response = Http::timeout(60)
             ->acceptJson()
             ->post('http://127.0.0.1:5005/search', [
                 'query' => $validated['query'],
             ]);

         // Jika Python AI mengembalikan error
         if (!$response->successful()) {
             return response()->json([
                 'message' => $response->json('message')
                     ?? 'Layanan AI belum siap. Pastikan Python AI sedang berjalan.',
                 'results' => [],
             ], $response->status());
         }

         // Pastikan hasil JSON valid sebelum dikirim
         $data = $response->json();
         if (!is_array($data)) {
             return response()->json([
                 'message' => 'Format respons dari Python AI tidak valid.',
                 'raw' => $response->body(),
                 'results' => [],
             ], 502);
         }

         return response()->json($data);

     } catch (\Illuminate\Http\Client\ConnectionException $e) {
         report($e);

         return response()->json([
             'message' => 'Tidak dapat menghubungi Python AI (koneksi gagal atau timeout).',
             'detail' => $e->getMessage(),
             'results' => [],
         ], 503);

     } catch (\Throwable $e) {
         report($e);

         return response()->json([
             'message' => 'Terjadi kesalahan internal: ' . $e->getMessage(),
             'results' => [],
         ], 500);
     }
    }
}