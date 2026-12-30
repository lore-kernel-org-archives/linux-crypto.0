Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645754;
	b=plvLlNsYq9i1nRSXed8RKXfknyB7sjtgufpjQwrY2zbvQBt3U+d2f2nnwlaF2LwEhumB
	 /9r2AYrhKdn3gUSl9PEjrDzB/GL4ccJFo1WkzznOKfvDZFf1qE14CIrXdWXZbKp7XLiVz
	 n6zh+k9k7MqvqPd2Qn7/bAaVrLPMcYG40rxWB+PHDXBBojudAZOumBqUXdl68YBrZgT3T
	 C3iFL8FHMyAUty00yHs+oAXzteEEZFt0Bgx0KvOeYJzAqbgaC0XJofdVxLwkvbGQh99Rd
	 +hOPxSNggVhMhZxFDhoR3tt7clzofiX2wgNlVErPiDOqh6xF05lErdXB/s66g43QKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q6ebNZ0RY+lysSSvoLAMitKNd4SgkdfKG8M8t1dgUQo=;
	b=k+5IOFQu62KI9RgyF42Wf+SJSlhX84massB5ss5oCvCuY9opSaGDU/+WI9qlkZGr1WTg
	 21eZDweq0bM3X9YIQ7ab2NnvNAvu3/R2h/e1fgtY5Kd9tw66sGKU59Rq33miyxkLYlrtQ
	 7oQ8+y890VXsa/0VF04wv75AIrzYk/Kj7roHUY9DDCK4bXgxQtZjQoAKX5DyLhbYMalHG
	 xOq3uhZG9ywVCGKcESZrxThiEECcjAtEswn7UwRB2BLQ1LWovZa3ri6cIUoSz0DjAhekE
	 n5154fGATN89sA72QA3MSr+egfNFutyekJAUiqWY5/mHw3AP0RR3C4rWe4M9uXbA91A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTgKmZ28;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA1F606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 15:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTgKmZ28
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0971F000D9;
	Wed, 30 Dec 2026 15:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645753;
	bh=Q6ebNZ0RY+lysSSvoLAMitKNd4SgkdfKG8M8t1dgUQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gTgKmZ28ubxyEdXvreLZYxx7JJ21aH96cYblGOC8FZtSjbsn8EcbB68S8ilCliWCf
	 Cszss8WzsTKEXn/o6g9JooFeM1nVDUgy6Lryb1Idlhv3QDfKt8Am0PcMl5rX5IFkH4
	 TSA0NVckKnugonyFbDAuJXTONp3sEZAd/+0NZFT6oLerNWTiMy7qfZkJ/HrU9jkM8T
	 R600ufNPVmoQGWUfjTeGuJ4o8063aTe1SM7kzqr9zw7CleL6tG1xDC/q42BHeTazwv
	 2/GXQukWzpkq/aINnCDsr2z51f7h11uyr2UnW/lzq8FcheoSkTnJdg3MJ0UVUfLssz
	 F6fDoJ1Kmagrg==
Message-ID: <sashiko-outbox-293019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: atmel - free IRQ before tasklet_kill() on
 remove and probe error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Nicolas Ferre" <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: "Corentin Labbe" <clabbe.montjoie@gmail.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261230153518.1757883-1-0xbeac@gmail.com>
References: <20261230153518.1757883-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 15:49:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: atmel: devm_free_irq() before masking HW IRQs and
  quiescing tasks
--

commit 2dd2907130d57f262b5890e308f80715a52bd3a4
Author: Yuansheng Yang <0xbeac@gmail.com>

crypto: atmel - free IRQ before tasklet_kill() on remove and probe error

This commit moves devm_request_irq() after DMA and buffer initialization
in atmel-aes, atmel-sha, and atmel-tdes, and calls devm_free_irq() before
tasklet_kill() and cleanup in their remove and probe error paths.

> diff --git a/drivers/crypto/atmel-aes.c b/drivers/crypto/atmel-aes.c
> index a321dcfcf561d..9ade9f429f56b 100644
> --- a/drivers/crypto/atmel-aes.c
> +++ b/drivers/crypto/atmel-aes.c

[ ... ]

> @@ -2437,6 +2439,7 @@ static void atmel_aes_remove(struct platform_device=
 *pdev)
> =20
>  	atmel_aes_unregister_algs(aes_dd);
> =20
> +	devm_free_irq(&pdev->dev, aes_dd->irq, aes_dd);
>  	tasklet_kill(&aes_dd->done_task);
>  	tasklet_kill(&aes_dd->queue_task);

[Severity: Medium]
Can freeing the IRQ before masking hardware interrupts and quiescing
tasklets and DMA leave a level-high interrupt asserted with no handler?

atmel_aes_unregister_algs() does not wait for in-flight or queued
requests in aes_dd->queue.  An active transfer or a queued request
started by queue_task before tasklet_kill() completes can enable iclk
and unmask AES_IER after devm_free_irq() has removed the handler:

CPU0                                  CPU1
atmel_aes_remove()
  atmel_aes_unregister_algs()
  devm_free_irq()
                                      atmel_aes_queue_task()
                                        ...
                                        clk_enable(dd->iclk)
                                        atmel_aes_write(dd, AES_IER, ...)
                                        <HW asserts IRQ>  <-- unhandled
  tasklet_kill(&aes_dd->done_task)
  tasklet_kill(&aes_dd->queue_task)
devres clk_unprepare()                <-- WARN(enable_count > 0)

Because these blocks use level-high shared interrupts (IRQ_TYPE_LEVEL_HIGH),
an unmasked interrupt with no handler causes an unhandled IRQ storm that
disables the shared IRQ line for other devices.

Without the completion path to call clk_disable(dd->iclk), devres cleanup
of devm_clk_get_prepared() also hits WARN(core->enable_count > 0) in
clk_core_unprepare() (and atmel-tdes leaks the enabled/prepared clock).

The same ordering issue applies to atmel_sha_remove() (where
atmel_sha_dma_callback() also unmasks SHA_INT_DATARDY before DMA stops),
atmel_tdes_remove(), and the err_algs paths.  Masking interrupts (or
resetting the block) and quiescing tasklets/DMA first would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230153518.1757=
883-1-0xbeac@gmail.com?part=3D1
