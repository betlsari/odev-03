<?php

namespace Tests\Feature;

use Tests\TestCase;

class ExampleTest extends TestCase
{
    public function test_sayfalar_acilir(): void
    {
        $this->get('/')->assertOk()->assertSee('Günün bulut ipucu');
        $this->get('/hakkinda')->assertOk();
    }

    public function test_api_ipucu_dondurur(): void
    {
        $this->getJson('/api/ipucu')->assertOk()->assertJsonStructure(['ipucu', 'platform', 'zaman']);
    }
}
