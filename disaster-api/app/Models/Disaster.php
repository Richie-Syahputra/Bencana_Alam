<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Disaster extends Model
{
    use HasFactory;

    // Tambahkan baris ini agar Laravel mengizinkan input data
    protected $fillable = [
        'nama_bencana',
        'level_bahaya',
        'deskripsi',
        'instruksi'
    ];
}