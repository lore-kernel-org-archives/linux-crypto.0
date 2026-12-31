Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696321;
	b=XyoFTFiFVkS7Z26+n/c99keK1jAjkiNlNK4jPlNRoh14pJqIfkjcqeMwJh7Jaw67qayG
	 MBnMY9yW8kgzj5TN1FacB+FRI2+aUxtbLR4RVfJCzIu0KzmZ8Hm9FNXEv+K9w/BbJJSLw
	 O8RPDujPLMyDSZH/rehYfqRc2uF1V9kkpQweRRPuVTE/5i6SdmtBPBLdRl0AZO+zKz+UX
	 p9u20X5gWqxQ0tkKWXaF4I8smultRVTUX7cU8AdDnkP8oBOPnmL5XRyOXzOeQ6slgasEm
	 dIJF0begcXZ7hAzRZ4pBJCRuayzxVUsja53FwXSSxm6dVtYLscZwHGIbCsX+jGfaR4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aBIO8XP8xmdkvivVJcAOW0ku6mN6eMEKNTcSuaO5LAY=;
	b=z03ApCHp0x1j61w/PanpRQTg0gdOMPsJvm6YqM7DonI8efUidh2cnH+GW0YIK1926z5H
	 QxfCGlC9+Oeer+U7IjObOYHBCl5EUBfBBuoq+VQVJwBmwLH77YoER+o5h1HNc7a61HrFB
	 d/9J4FSrg5HsqTOYQsflokl7KtwaurKE2GSSKHwq8Q0sZ6wJRwaaz40g2dq7bvQT2d12u
	 ODCQWzr9Z3hQ22B4uX8glKAS5BtGbDhAtWjBr7R86Q9hBNLSBB+Ot4cveblWGkR5YBZ1K
	 N4JmIVPCAnRu3Sbckdb8WHCmpHMdDn66l/7NdcxJxt4/QRcRh4Snwpvnmw+/b8h2Eqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcyk1XVR;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1A2606A685
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 05:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1A2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcyk1XVR
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso3794653a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 21:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696321; x=1799301121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBIO8XP8xmdkvivVJcAOW0ku6mN6eMEKNTcSuaO5LAY=;
        b=zcyk1XVRauYPTM3HGNkkChlw9/mc+6hhsIdoF5eM7XpiHmT/J8BFRck8JXwmjaNRV4
         STH/18SKLh/kwcFuDPbqmp205/UD1IW13ubKdy3SYfQQsxKtKK+2bde6B/BeSP53torf
         bejN9DaZoAZgG0GeIN4YaLsMRuC567kvWkYVLkU4WcLNL24LNWYy8kt/p05enSElhQGF
         bXmZ4Zrd+3o0XRgWHTlnYaUb5JzFvOwsTWv5Tm90JpiTnlepvXAi62RuzwtYyFb6xg/n
         tPCGEsahvFQ3qJc1/onDkhsVmKZLwTOvsPqIBpI0aEe3WRlV8bghEWRJW3LtXX4EQczL
         OBPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696321; x=1799301121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aBIO8XP8xmdkvivVJcAOW0ku6mN6eMEKNTcSuaO5LAY=;
        b=ZUP1G127A0SK3GZ9vnvixYIllhVTa8rIfeCVSp8OV9D8sxOH2SyqoOcMEU0Gmnyk0I
         waCuFRDEGmoPsv6eX/61vRRqP8Nrs2/dc1BModbAbf2iBmVMQkJNuJiKisWgcKr5uMKc
         195W3UTAI33YQ+0p5I82/TAAhEQxZak0OrNP7ekTnU8nCFrlcOLktua4OlOpU+rLNHCA
         NNzfZwssXUwcbayQ8KzEcCAcHedpMAQZoVuOwzuj31ssbzEMZzV4c8By30kAkhyKslC2
         7JST4mt4p2PK1qK7+izRhwtyDDxAT9RECqbit1DRok0oeeLKy5ukqh2I7wga6id6zHQ3
         D5oQ==
X-Forwarded-Encrypted: i=1; AL+hErFMs2UqhzPa563RzZEFzG23vOtBRfb8SPI1twUi6DyEh/uU4vdEQPpMA4IiKhV29khm6YTjZufaM2NZ32k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcgm9xdxNsYhOBDXidYGDWWa0Q7ptKAkjgJ+7dSp0Ifih+UQoP
	wS/q8+GqvTi+E0aAtsgVdcTBbLDdV4OboJzmwaz/BMCM2YzLNz7fhFHU
X-Gm-Gg: AZFdTZc3sVLXh8JMf6VZnl9tzNBuiauX1n9fAj1g7RiAPLK7J3v2KDrxvsC753EJ7ZT
	KBhzS98oYg2pKh51EMs4DwCM2esBBENbevV4VZOQQeB+TUdnlNOsRx8tt90OIGjcWs/6QnLkY2M
	lNEPid14pVout424ssfz1ebgy0S+AT+2PsmVIWg6lpoJcivOaLnPWMoOWfi/yyyXHPeuOVGnZRW
	N88SOLuaQQ0jDm4ydKuW8aSLwVdspYCSPSrQgomdSx9EkJj5NshiAdX7CJlqMph//+qh7iFAWQx
	TI6Voo/wqJ9mVRl8RCOvNYFuS7l8Nyy7LX/v2Maqi1ZFs7gVgDfDnglG128mpSP5Bo8M/4SPkKx
	d7V00nUETM96nhv88m+ORsutVIuStXOxVCE8B+L3WWPpdRHwmMUzRH6dbQ39/mCy/ksDelXN6+p
	dua+ZnM2PM+1htv2sn6Deh/qQYnGoIurZnDyFWW50yfspZV5zMgi71wNWpahlcX0qneobXXm7gm
	7c038qnAAOwFXreOlLkkCpjeV8UGeQGamMc3NwA022It5/lCnY0RDlE1wm4ubmmkeyCoXaEW+Df
	uPxzUNBmNB/9nczDsQ67HLrmlAWEA7z+w4c=
X-Received: by 2002:a17:90a:d2ce:b0:3bb:758c:9d51 with SMTP id 98e67ed59e1d1-3bbbae9fa73mr21119327a91.6.1798696320639;
        Wed, 30 Dec 2026 21:52:00 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm62095671a91.12.2026.12.30.21.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] crypto: atmel - free IRQ before tasklet_kill() on remove and probe error
Date: Thu, 31 Dec 2026 13:51:54 +0800
Message-ID: <20261231055154.2176781-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293019@kernel.org>
References: <20261230153518.1757883-1-0xbeac@gmail.com> <sashiko-outbox-293019@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the review. The finding is valid:

> - [Medium] crypto: atmel: devm_free_irq() before masking HW IRQs and
>   quiescing tasks

Agreed. Unregistering the algorithms does not drain active or queued
requests in aes_dd/sha_dd/tdes_dd->queue, so detaching the shared
level-high IRQ before quiescing tasklets, DMA callbacks (such as
atmel_sha_dma_callback() unmasking SHA_INT_DATARDY), and hardware
interrupt masks can leave an unmasked interrupt asserted with no handler
and leave iclk enabled across devres clk_unprepare() (or leaked in
atmel-tdes).

In v2, I will switch all three drivers to plain request_irq()/free_irq(),
serialize clearing AES_FLAGS_BUSY/SHA_FLAGS_BUSY under dd->lock after
clk_disable() (matching atmel-tdes), and add a shared
atmel_{aes,sha,tdes}_quiesce() helper used by both remove() and err_algs
that:
1. Drains in-flight and queued requests while the IRQ, DMA, and tasklets
   are still active, then marks stopping under dd->lock so handle_queue()
   rejects any further starts and the ISR/tasklets/DMA callbacks do not
   re-arm work, start new DMA, or unmask interrupts.
2. Runs synchronize_irq(), kills both done_task and queue_task (fixing
   the inverted kill order in atmel-sha), terminates DMA channels with
   dmaengine_terminate_sync(), and kills any tasklet that a pre-stopping
   DMA callback may have scheduled (queue_task in AES/SHA, done_task in
   TDES).
3. With iclk enabled, masks all hardware interrupts (*_IDR = ~0U),
   disables PDC when !has_dma, resets the block (*_CR_SWRST), flushes
   the posted writel_relaxed() via an *_IMR readback, and only then
   calls free_irq() before disabling iclk.
4. Balances iclk disable if a timeout still left *_FLAGS_BUSY set.

Thanks,
Yuansheng
