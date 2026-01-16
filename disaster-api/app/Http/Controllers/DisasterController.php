<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Disaster;

class DisasterController extends Controller
{
    // READ ALL
    public function index() {
        return response()->json(Disaster::all());
    }

    // CREATE
    public function store(Request $request) {
        $data = $request->validate([
            'nama_bencana' => 'required',
            'level_bahaya' => 'required',
            'deskripsi' => 'required',
            'instruksi' => 'required',
        ]);
        return Disaster::create($data);
    }

    // UPDATE
    public function update(Request $request, $id) {
        $disaster = Disaster::findOrFail($id);
        $disaster->update($request->all());
        return $disaster;
    }

    // DELETE
    public function destroy($id) {
        return Disaster::destroy($id);
    }
}