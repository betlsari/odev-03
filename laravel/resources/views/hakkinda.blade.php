@extends('layout')
@section('baslik', 'Hakkında')
@section('icerik')
<h1>Hakkında</h1>
<p>Bu proje, aynı uygulamanın iki farklı ortamda yayınlanmasını göstermek için hazırlanmıştır: GCP Compute Engine üzerinde Laravel, Cloudflare Workers üzerinde JavaScript.</p>
<p>API uç noktası: <a href="/api/ipucu">/api/ipucu</a></p>
@endsection
