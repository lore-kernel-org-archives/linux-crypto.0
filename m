Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653804;
	b=3p7AAuWeC1LAG8fHtmL/Jx247JIwdJBjLBvr/MwdQxepZlhhCaMmdjP1d3q5zlIz1YpO
	 610lkZb6eulihUpx6uYmhrieEq2bhJ5v3pF9kCqJnfLMLjH7lvgilW0B56Vk3RmAzQFGP
	 CHtG5/b5x7Gnx61YqJY62sOFU/TDtlE8s2+VmrooI+Mw+OiOlBOa+y7X9yAl6ZgRhff3H
	 8PcttqjZfsOVzhoQzPjshnOMDjHlSSbqwvCkuzRfhaOOos3sQOtiOzqtDDWhBvv2BEDbK
	 UuGgK+/Yu2VJeDoeVy010R0KPR0nib3Jcal4/nDHHGwKGywnOXrRIq21tZAWGb2UdlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bZM8NNM0Q403ByWxXPYS4E2jCcnX6QtrtO4MA7SI/5Y=;
	b=b2L6HjrDEKzclHPWnUB/cYUo1/Zxm+eAD8NlELj88istsvSkWH/1UOwyK/WH3tbZkR/b
	 GdWDJF9o53Qp4NT0QlCH+ZvaSY7UV3wpJTUybYDL+h7MbcDT6oEQQTTRrHZxxxEye0/S5
	 0fhlCvHx+qeS6tymuJ5iGpoqijZwGYXjdPmSsjGQzboQIIDfd7M2fDJA6ulib1FPaBNxC
	 A8r5xsYuWlJzt7vK293ZOPSO0qs9jb3zwgmuk/uOnF1kAqeI8CwCk7AzF71NTay4Zwkqg
	 iAvoa/oSaI5d3mzStgUjVHafE4M7D62DouN1/XdPyNlwF9iI4LdYqM6TWQxnJLaM6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vysy4hFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104A7606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 18:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vysy4hFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8BA1F000CE;
	Wed, 30 Dec 2026 18:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653803;
	bh=bZM8NNM0Q403ByWxXPYS4E2jCcnX6QtrtO4MA7SI/5Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vysy4hFDtmx8cZ66zZLgcILLvizVsUA07qT4e5UPE45vraDEw7UBDeadIf+h13E6M
	 K5edJI6CB1SivJ5b3TYTP2uAHeGg+oDpK7fhJMFhKPq8RXP3wXjZi4LaWaU+KnmHGk
	 MXdnnmmh1xOB9xuMJK1q6nWT8q0dUIk5pDG1cZYFWqoUE7SnO5HhvI/+4L8fGZKwY7
	 N5qa2i4og43JwLOE7+Pmd45s4Y56jm7clHznTBNiYBDoZYSdW/z58uU5OcQfyXKv7Z
	 gm1DCzZQEJGzEeBzwG+B+PXMOexUDq9TYWkOUw68RmARE67Jrnda/R476z3u10bacl
	 9u865Nt1G7AUA==
Message-ID: <sashiko-outbox-293163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: s5p-sss - free IRQ before killing tasklets and
 disabling clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Vladimir
 Zapolskiy" <vz@mleia.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261230175202.1827173-1-0xbeac@gmail.com>
References: <20261230175202.1827173-1-0xbeac@gmail.com>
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
Date: Wed, 30 Dec 2026 18:03:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: s5p-sss: redundant devm IRQ wrapper with manual
  devm_free_irq()
--

commit 7f2aa40d3201f3fca4dc7f58b126b36265cfebe0
Author: Yuansheng Yang <0xbeac@gmail.com>

crypto: s5p-sss - free IRQ before killing tasklets and disabling clocks

This commit calls devm_free_irq() before killing tasklets and disabling
clocks in s5p_aes_remove() and on the err_algs rollback path of
s5p_aes_probe(), moving tasklet_kill() after algorithm unregistration in
s5p_aes_remove().

> diff --git a/drivers/crypto/s5p-sss.c b/drivers/crypto/s5p-sss.c
> index 43b148277fe43..7dcbf92eda03b 100644
> --- a/drivers/crypto/s5p-sss.c
> +++ b/drivers/crypto/s5p-sss.c
> @@ -2271,6 +2271,7 @@ static int s5p_aes_probe(struct platform_device *pd=
ev)
> =20
>  err_algs:
>  	crypto_unregister_skciphers(algs, i);
> +	devm_free_irq(dev, pdata->irq_fc, pdata);
>  	tasklet_kill(&pdata->tasklet);
>  	tasklet_kill(&pdata->hash_tasklet);
> =20
> @@ -2289,8 +2290,6 @@ static void s5p_aes_remove(struct platform_device *=
pdev)
>  	struct s5p_aes_dev *pdata =3D platform_get_drvdata(pdev);
> =20
>  	crypto_unregister_skciphers(algs, ARRAY_SIZE(algs));
> -
> -	tasklet_kill(&pdata->tasklet);
>  	if (pdata->use_hash) {
>  		crypto_unregister_ahashes(algs_sha1_md5_sha256,
>  					  ARRAY_SIZE(algs_sha1_md5_sha256));
> @@ -2298,6 +2297,9 @@ static void s5p_aes_remove(struct platform_device *=
pdev)
>  		pdata->res->end -=3D 0x300;
>  		pdata->use_hash =3D false;
>  	}
> +
> +	devm_free_irq(&pdev->dev, pdata->irq_fc, pdata);

[Severity: Low]
Should s5p_aes_probe() switch to plain request_threaded_irq() and
free_irq()?

With devm_free_irq() in both err_algs (which err_hash falls through to)
and s5p_aes_remove(), every exit path after devm_request_threaded_irq()
now frees the IRQ manually.  Automatic devres release is never reached, so
the devm wrapper only adds unnecessary allocation and lookup overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230175202.1827=
173-1-0xbeac@gmail.com?part=3D1
