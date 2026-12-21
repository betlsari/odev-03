@extends('layout')
@section('baslik', 'Ana Sayfa')
@section('icerik')
<h1>Günün bulut ipucu</h1>
<p id="ipucu" class="kart">Yükleniyor…</p>
<button id="yeni">Yeni ipucu</button>
<p><small id="bilgi"></small></p>
<script src="/app.js"></script>
@endsection
