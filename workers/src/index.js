const ipuclari = [
    'Kullanmadığın sanal sunucuyu sil; açık kalan kaynak maliyet yaratabilir.',
    'Yayın ortamında APP_DEBUG=false olmalı.',
    'Web sunucusunun belge kökü Laravel public dizini olmalı.',
    'Parolaları ve API anahtarlarını Git deposuna ekleme.',
    'Sunucusuz mimaride işletim sistemi bakımını sağlayıcı üstlenir.',
];

export default {
    async fetch(request) {
        const { pathname } = new URL(request.url);

        if (pathname === '/api/ipucu') {
            return Response.json({
                ipucu: ipuclari[Math.floor(Math.random() * ipuclari.length)],
                platform: 'Cloudflare Workers (JavaScript)',
                zaman: new Date().toISOString(),
            });
        }

        return new Response('Sayfa bulunamadı', { status: 404 });
    },
};
