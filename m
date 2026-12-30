Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645546;
	b=VjzD5zppwSZKmHIIp99UnmayR5m6AY8ZAVmVauegjp9pv0+CbU1FzDkECDBmcooe5u2q
	 ePKntXCb4ngk4anfB98xqogzi1BmIUxIURgxFeq5Evbujbnwwbrt9yjSCmsvjsef+Uayg
	 hQwMYHVAw9EfRWmCFQ9ZGnLmv+gvtoKk5pOvtgLwj75pQbBp6tGq7Vlg+Nxwvi9nn57iI
	 t1dBwFJWgcCaLwDiKSIfWNe3LBbI2A7GVpFvJYfEamUJaKvi70BMi8pfdjRRvLW5fX7Iq
	 e5/gtPv2ysMKlQ4g6spV4URKNq7tRDeyqqLdSlB5o2t/2jLtUOIVMoM6ch1NDCDYBBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bdidgrkv58vtGPgYRgiawy2u2AUcrdY3mUNZUkhnNRM=;
	b=JmRACns4tMYU8wLT8YUY2w8SuF2UHf3eg1jDvVpxdBsh3ndE7ZLC54qntai6MiVzHYqy
	 faoZBID4RkZQ5QWG3n3oydXG6Z9efWbIy6npDxg6k3dPWUeN4N3f3Y40Q3BjInJxTpang
	 uAY5SOHva9+rOV0uR3wZeaqK8ZEtZDZUwLnKX6xjY08sf4H2yy8oRVQ0fM8Jr21ISWi55
	 Ar064PTaYef2d/WcoiHL+UABsYiicURDDcYN8Sz+tTk+/6123KtBpWhe192oIk2wm1CE0
	 wqkGwkhtlxMzhZEQO1yDH3ErG2i/bR+0ie5wZliiMkRgtOnYAkR23mz0Rr4NLLPyKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M95D5Hp8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AA5606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 15:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M95D5Hp8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E20E1F000D9;
	Wed, 30 Dec 2026 15:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645545;
	bh=Bdidgrkv58vtGPgYRgiawy2u2AUcrdY3mUNZUkhnNRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M95D5Hp8OgEj3LSrw6hVtzNTrn0yVESzMjis8ltMrqGJWRh1trqWHsxpf9vZ2KgR8
	 YoNE9eURo7q4DixCcetnFRy/bEpGKY6+W0IOWYA6/6O6pzYu7saWCeMi9eL6k7gz+Y
	 NHqh6r7tf5lS6LE7e0W/GNYx7E2ip6J75uW5k2XwC6A1gVlBv2uzQsGECwJnhcntvX
	 vBK0Zw7rns3WYkoSvzOUZt8VlUEuUy9S93SANid3+PopwSWtViVywu5h0gnjUXpLbN
	 /rHgFyJEqXH5FW1/DbZwr9LoXp3UxZpGt3f53wJcJzlaHtWlc+IKtoopE4MQc0Kb0S
	 tZAa4nyPrLHXQ==
Message-ID: <sashiko-outbox-293000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in
 aspeed_acry_remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>, "Neal Liu" <neal_liu@aspeedtech.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Joel
 Stanley" <joel@jms.id.au>, "Andrew Jeffery" <andrew@codeconstruct.com.au>
Cc: "Ryan Chen" <ryan_chen@aspeedtech.com>, "Billy Tsai" <billy_tsai@aspeedtech.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261230153458.1757591-1-0xbeac@gmail.com>
References: <20261230153458.1757591-1-0xbeac@gmail.com>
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
Date: Wed, 30 Dec 2026 15:45:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: aspeed: freeing IRQ before crypto_engine_exit() breaks
  remove()
--

commit 833da994779eb3432a4f2c0574d86868b42fd8ad
Author: Yuansheng Yang <0xbeac@gmail.com>

crypto: aspeed - free IRQ before tasklet_kill() in aspeed_acry_remove()

This commit moves devm_request_irq() to the end of aspeed_acry_probe()
and adds devm_free_irq() and tasklet_kill() before crypto_engine_exit()
in aspeed_acry_remove().

> diff --git a/drivers/crypto/aspeed/aspeed-acry.c b/drivers/crypto/aspeed/=
aspeed-acry.c
> index 7ef7013aeb7db..9ab089259490f 100644
> --- a/drivers/crypto/aspeed/aspeed-acry.c
> +++ b/drivers/crypto/aspeed/aspeed-acry.c

[ ... ]

> @@ -793,8 +795,9 @@ static void aspeed_acry_remove(struct platform_device=
 *pdev)
>  	struct aspeed_acry_dev *acry_dev =3D platform_get_drvdata(pdev);
> =20
>  	aspeed_acry_unregister(acry_dev);
> -	crypto_engine_exit(acry_dev->crypt_engine_rsa);
> +	devm_free_irq(&pdev->dev, acry_dev->irq, acry_dev);
>  	tasklet_kill(&acry_dev->done_task);
> +	crypto_engine_exit(acry_dev->crypt_engine_rsa);
>  }

[Severity: High]
Can calling devm_free_irq() and tasklet_kill() before crypto_engine_exit()
break teardown when an RSA request is in-flight or queued?

aspeed_acry_unregister() only unregisters the algorithm for new lookups;
it does not drain requests already executing on hardware or queued in
acry_dev->crypt_engine_rsa.  Those requests only complete through
aspeed_acry_irq() -> done_task -> crypto_finalize_akcipher_request().

Because engine->kworker is still running until crypto_engine_exit(), it
can also dequeue a pending request and trigger hardware DMA after the IRQ
has already been freed:

CPU0 (remove)                     CPU1 (kworker)
aspeed_acry_remove()
  aspeed_acry_unregister()
  devm_free_irq()
  tasklet_kill(...)
                                  crypto_pump_requests()
                                    aspeed_acry_rsa_trigger()
                                      /* starts DMA, no IRQ handler */
  crypto_engine_exit()
    crypto_engine_stop()          <-- stalls 10s, returns -EBUSY
  /* kworker leaked; devres frees buf_addr, crypto_engine, acry_dev */

With completions cut off, engine->busy stays true, so crypto_engine_stop()
stalls for 10 seconds and returns -EBUSY without clearing engine->running.
crypto_engine_exit() then returns early and skips kthread_destroy_worker().

When aspeed_acry_remove() returns, devres frees acry_dev->buf_addr before
gating the clock, along with struct crypto_engine and acry_dev, leaving
active DMA, a leaked kworker use-after-free, and hung RSA callers.

Keeping crypto_engine_exit() before devm_free_irq() and tasklet_kill()
(and clearing ASPEED_ACRY_INT_MASK and ASPEED_ACRY_TRIGGER before freeing
the IRQ) lets in-flight requests drain while the IRQ and tasklet are still
active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230153458.1757=
591-1-0xbeac@gmail.com?part=3D1
