async function getir() {
    const kutu = document.getElementById('ipucu');
    try {
        const yanit = await fetch('/api/ipucu');
        if (!yanit.ok) throw new Error(yanit.status);
        const veri = await yanit.json();
        kutu.textContent = veri.ipucu;
        document.getElementById('bilgi').textContent = 'Çalıştığı ortam: ' + veri.platform;
    } catch {
        kutu.textContent = 'İpucu alınamadı.';
    }
}
document.getElementById('yeni').addEventListener('click', getir);
getir();
