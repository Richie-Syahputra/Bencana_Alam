<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
{
    Schema::create('disasters', function (Blueprint $table) {
        $table->id();
        $table->string('nama_bencana'); // Contoh: Gempa Bumi, Tsunami
        $table->string('level_bahaya'); // Contoh: Rendah, Sedang, Tinggi
        $table->text('deskripsi');      // Penjelasan singkat
        $table->text('instruksi');      // Apa yang harus dilakukan
        $table->timestamps();           // Mencatat waktu data dibuat
    });
}

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('disasters');
    }
};
