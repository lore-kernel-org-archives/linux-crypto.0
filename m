Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645443;
	b=gHyMhAwV5RdJY084fbWhXJg/qeomcYRv0KXvfgQiPzGgTW2bsb8KWOwYZwj0otxZhTHk
	 QBXsy6CaKqesMGO5JPL/ilB672+OTbpHY+RunvP3amTWbcjW9NPwRdf4gOgfrDorFkHVW
	 IxnJqk22kSuPsg6Hgu7Jt+2/Skr6uEgDv+rfIR8EKOpdeWmmBxqWib8poEtFqipJOrn9+
	 W0RcxxnQl9mZpQ/pmQlrLJ8dZ7E0fyJsTKHS215aq3vXa6QhZXdLl6ObAvXPwIa/oCSKw
	 5Yl34C+gUgQ0bBdk/ZxJstRtsrJlG1i5g+izoyG4PWnbfPsfZuTg4TtW4yeCHBA6/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z9lzij4ubjgUlV4hgIcEIzTDRmJunhRRzw3QJTfb0DA=;
	b=Rtn+zUJeixU0Vv6sYDQMjxaBSOavYB7puwqBhWkrPLwEyIQCCfvuf6oQhGh2uBDCJwAU
	 5pVaAT7tLj26yC+YlQX9ASPr+gLXq3BwJJaFtNwxoXfy4CORtmvrEaRDiaghG7fyIPo4k
	 +gYUSJf8345jcj6qS1oWLojrUSoY4tttDnXGm6Bz5TwRPJCgqgGHA89vMpaafAUj92pPw
	 sjrMPfqT2m9hsOG4pazDo4vG5Op0QxRiqgu0YMVCuuwvr8x9SrjF6x3Xn7s6jLnDFMAMZ
	 NqnmGkh7z8XNBlxTxmbJycttRmsiAKUFrwMKgEyBCtRBgRvpvGWny9eR/5AjDSzseZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbqBglzE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E4A606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 15:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbqBglzE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 830A31F000D9;
	Wed, 30 Dec 2026 15:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645443;
	bh=z9lzij4ubjgUlV4hgIcEIzTDRmJunhRRzw3QJTfb0DA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cbqBglzEkLv/c1C41VGP3J293Bkuab9F3933Qp51jX0uVR968H6oSdl/tQB3ue81Q
	 M1JYNejzRIpJgqmf+mp3E3ygq1MYqreINYo82RwnR8Dh5+/+5hW1S06QhGE9obDoCx
	 AGQPjHkYcqTb7PjX8LP/f62uMrkHvAhuOwV9M4/iuBJA4af1ODpKxUaXxo6UVAgTZQ
	 NictKOpkzLpGgjs9LMQREmolRdp5dlr1RWks0jqNnQCZ7MBMzbe1YjH10wvVuLpo6E
	 XwxHSTmN1kVQ+yhAdhtlwNPOP2ZsTQwXvsQJMBg06lsypDbZL3RFweAAba4t/sxF00
	 HxIcCKRjGIKCg==
Message-ID: <sashiko-outbox-292995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in
 aspeed_hace_remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>, "Neal Liu" <neal_liu@aspeedtech.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Joel
 Stanley" <joel@jms.id.au>, "Andrew Jeffery" <andrew@codeconstruct.com.au>
Cc: "Ryan Chen" <ryan_chen@aspeedtech.com>, "Billy Tsai" <billy_tsai@aspeedtech.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261230153507.1757728-1-0xbeac@gmail.com>
References: <20261230153507.1757728-1-0xbeac@gmail.com>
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
Date: Wed, 30 Dec 2026 15:44:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: aspeed: freeing IRQ before crypto_engine_exit() breaks
  teardown
--

commit 55a378f4d7cacdec0c645c2c0b881374f6da5268
Author: Yuansheng Yang <0xbeac@gmail.com>

crypto: aspeed - free IRQ before tasklet_kill() in aspeed_hace_remove()

This commit moves devm_request_irq() to right before aspeed_hace_register()
in aspeed_hace_probe(), adds tasklet_kill() to the probe error path, and
reorders aspeed_hace_remove() to call devm_free_irq() and tasklet_kill()
before crypto_engine_exit().

> diff --git a/drivers/crypto/aspeed/aspeed-hace.c b/drivers/crypto/aspeed/=
aspeed-hace.c
> index 4c44304ad866d..dd5776e6b0722 100644
> --- a/drivers/crypto/aspeed/aspeed-hace.c
> +++ b/drivers/crypto/aspeed/aspeed-hace.c

[ ... ]

> @@ -249,13 +252,14 @@ static void aspeed_hace_remove(struct platform_devi=
ce *pdev)
>  	struct aspeed_engine_hash *hash_engine =3D &hace_dev->hash_engine;
> =20
>  	aspeed_hace_unregister(hace_dev);
> -
> -	crypto_engine_exit(hace_dev->crypt_engine_hash);
> -	crypto_engine_exit(hace_dev->crypt_engine_crypto);
> +	devm_free_irq(&pdev->dev, hace_dev->irq, hace_dev);
> =20
>  	tasklet_kill(&hash_engine->done_task);
>  	tasklet_kill(&crypto_engine->done_task);
> =20
> +	crypto_engine_exit(hace_dev->crypt_engine_hash);
> +	crypto_engine_exit(hace_dev->crypt_engine_crypto);
> +
>  	clk_disable_unprepare(hace_dev->clk);
>  }

[Severity: High]
Does freeing the IRQ before crypto_engine_exit() prevent in-flight
requests from draining during device unbind?

aspeed_hace_unregister() only stops new algorithm lookups; it does not
drain requests already in flight or queued in crypt_engine_hash and
crypt_engine_crypto.  Both engines rely on aspeed_hace_irq() scheduling
done_task to finalize requests and clear engine->busy.

If a request is in flight when aspeed_hace_remove() runs, freeing the IRQ
first leaves it unable to complete.  crypto_engine_stop() then stalls for
10 seconds per busy engine and returns -EBUSY, so crypto_engine_exit()
skips kthread_destroy_worker().

When remove returns, devres frees struct crypto_engine, the coherent DMA
buffers, and hace_dev while hardware DMA and the leaked kworker are still
active, causing a use-after-free and leaking streaming DMA mappings.

Calling crypto_engine_exit() for both engines before devm_free_irq() and
tasklet_kill() would allow in-flight work to finish while still stopping
interrupts before clk_disable_unprepare().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230153507.1757=
728-1-0xbeac@gmail.com?part=3D1
