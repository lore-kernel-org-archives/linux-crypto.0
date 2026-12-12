Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047687;
	b=qlQvhSpJH3CX7eaUGEWGmpkUt+r+cvQxHpnq+c3AJpfuRwxKq0hrnK0jh2ExVNTJyyer
	 uarXFzDFv/FG0m8VMUiYf4PPEPA0ksQ540K7JxVqdPUuyAykMLebvLuet8VylUCeuzlhV
	 p3Wbg255e1qqeuruFqBWz2nC8h1hrCmnDtye7xIpm4idaRogp/UrRfNwvhK01dVDqtqAv
	 m9c7dgpFlcjjE8cLlpoqSqnxuzPyd8QoygaG2i1hqy5Fd7Lh0D3lVzycTpCtUDk6GtLSS
	 yJhy4mvSkyyGvWSzfzkWvyv58CAHjGkcOR2sRa63qtQcg5Ce0/2v1Dd1cKluKjYhRsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C9jBX6bPM4EMUqQ4WhTaxELxg2aU9KHS4piCDgYxt3I=;
	b=RrT08MNFAZML97yVwRx2XW2+l5bX9QoRDj4iwfdQiMbwvVLaCe2pslvqWRqRqqT/Kq1z
	 7b5rLXvMbJTawPxcMPzAQxygDxvGfuiHTGRzF7wItTPxHhYhimdXD3WacUmxHbhZ1uKFA
	 UEhNqEYP87JS+Fj5tID/PEu3XhMnhF9G8bnfNJCSHNQCOkTUU8/oUjcKT07KzgEX8xEoQ
	 DkWMvGHD5MST2oH04jPocouTUdqFqKsHrOOO/VJcoIBfREvWQ99lIBgPyhUBn99QLvj8b
	 CZqkxX5HIOzGJxCEG5uxGyylmD92NXPuXHQzoc5wtkBwy4RU08XO4zF9PD84Z7fL3UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYWIFxFS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F33606A327
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 03:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYWIFxFS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6E51F01566;
	Sat, 12 Dec 2026 03:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797047687;
	bh=C9jBX6bPM4EMUqQ4WhTaxELxg2aU9KHS4piCDgYxt3I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fYWIFxFSb3HYRotf2T60T1MhF4FThmBa2MY54g0jVwePB+k/brucT3CPL1lKtGpaV
	 JFwo9TC9L+2wWz6yaFPVeNKzoDa4SZRVBfD3jnYqvBmHzauxv0sPM1WldlTWGdkVOd
	 PIgKE0EtXyAKpCWrTy/TrYYWGL7fKvMYzI+R5mMgYdSsyHQ9Xvl46o04LqTUiVPh/L
	 bD5ZvxaUVqaaT5wyID+0x9w9NhWEJOsWeV3GHdExGaUMq1isan/rQjL0dpiI1e75zB
	 VI2M/zrB+NfUKUclZR/8LBozNta3JJxgyEAVpjf2UPKV1AUf9hg+FZ2Q6mYt0v2nZQ
	 KOeY0YcKYgz4A==
Message-ID: <sashiko-outbox-264963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: s5p-sss: init tasklets before requesting the
 IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Vladimir
 Zapolskiy" <vz@mleia.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 03:54:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: s5p-sss: s5p_aes_remove() kills hash_tasklet before
  ahash unregister
--

commit bd3bf96fe41dc9109b63aedf811cbae3b5a9b3ac
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

crypto: s5p-sss: init tasklets before requesting the IRQ

This commit initializes both tasklets and crypto queues before
devm_request_threaded_irq() in s5p_aes_probe(), and moves
tasklet_kill(&pdata->hash_tasklet) out of the use_hash branch on error
and removal paths.

> diff --git a/drivers/crypto/s5p-sss.c b/drivers/crypto/s5p-sss.c
> index a70102799223d..5e732e17e036a 100644
> --- a/drivers/crypto/s5p-sss.c
> +++ b/drivers/crypto/s5p-sss.c

[ ... ]

> @@ -2292,12 +2291,12 @@ static void s5p_aes_remove(struct platform_device=
 *pdev)
>  	crypto_unregister_skciphers(algs, ARRAY_SIZE(algs));
> =20
>  	tasklet_kill(&pdata->tasklet);
> +	tasklet_kill(&pdata->hash_tasklet);
>  	if (pdata->use_hash) {
>  		crypto_unregister_ahashes(algs_sha1_md5_sha256,
>  					  ARRAY_SIZE(algs_sha1_md5_sha256));
> =20
>  		pdata->res->end -=3D 0x300;
> -		tasklet_kill(&pdata->hash_tasklet);
>  		pdata->use_hash =3D false;
>  	}

[Severity: High]
Can moving tasklet_kill(&pdata->hash_tasklet) before
crypto_unregister_ahashes() cause a use-after-free of pdata?

tasklet_kill() only waits for a scheduled or running instance to finish
and does not prevent subsequent tasklet_schedule() calls.  Because
algs_sha1_md5_sha256 remain registered until crypto_unregister_ahashes()
completes, a concurrent or in-flight hash request can still trigger
s5p_aes_interrupt() and reschedule hash_tasklet after tasklet_kill() has
returned:

CPU0                              CPU1
s5p_aes_remove()
  tasklet_kill(&pdata->hash_tasklet)
                                  s5p_hash_enqueue()
                                    s5p_hash_xmit_dma()
                                  s5p_aes_interrupt()
                                    tasklet_schedule(&dev->hash_tasklet)
  crypto_unregister_ahashes(...)
  clk_disable_unprepare(...)
device_unbind_cleanup()
  devres_release_all(dev)
                                  <softirq>
                                  s5p_hash_tasklet_cb()
                                    ... <-- use-after-free of pdata

When s5p_hash_tasklet_cb() runs after devres_release_all(), it accesses
freed pdata and unclocked, unmapped hardware registers.  Moving
tasklet_kill(&pdata->hash_tasklet) unconditionally after the
if (pdata->use_hash) block, matching the err_hash to err_algs teardown
order in s5p_aes_probe(), avoids this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212034427.2879=
391-1-yuanfuxie@stu.pku.edu.cn?part=3D1
