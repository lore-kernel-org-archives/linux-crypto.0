Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049534;
	b=Li1Q8rcKEXqP8iYbcJgK6tn7F2b2dMMAIbdm/0bNnAeWWeZKzvHDEttXUMFfu6iU3bS4
	 MrebE83AtmHaigMXmRUyuwIyEQ9DQ9a4/Rk3Nyf8PxktdRxCTgkNy4BWU+OlGGQnmGJbW
	 OPc0LzoxffQocrxSYi+vqTfqcmmoorMOh52lNKiXzru0q9W4lAKuCf3jQVUdCntgLTIJj
	 RRXfMoysuEuz5frRlnl6JaKsv+aijEfc0Jq5gcph+GPaPNy0OcypDR/UjrV9iwlee6JFL
	 0BpfIxLMLPZj3RdAW7ge3chuLsNa6RD6OlYEMijv6TlKaIBZ67QhiB2wBli1ZutREEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bky28ieAHNPBgwaA+WwgQ+4WXEd9yFgE+SGr65//1/Q=;
	b=QpZATV9scIB3XpZllPxOv9WCaCCQTudelD43Y/66u50joPdd8wCr/I6xsQTXUb+CFzpC
	 4N9zqcf6Z+eGamilSQWv3/Wd7ndy+aNJacmdRKZ2ATJRvs2gwjuAomLSLbfJrdPJZdFTD
	 riLJYkEkgq0jSQIu9vkvbXNt4rJ3HdO4LxN0pwEPZ5Bdt38oHE/aGXK92rUwTSlgCXzvF
	 8eyBo2wmRKuZRuNIF6nFGRUExCAbwnBVi8+EU1vGXpiFbO5ctE0+sCkYxKD4gYZiN2jWr
	 hfLFfBs0VW9v+vCzykPQKMYjBTmd8oFbf3JfKbuObhaargtLCqJAxOAVpD8uSWHPQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8GSx3bZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3433E606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 18:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8GSx3bZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4F6A1F000DA;
	Wed, 23 Dec 2026 18:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049534;
	bh=Bky28ieAHNPBgwaA+WwgQ+4WXEd9yFgE+SGr65//1/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f8GSx3bZb4iWY9OG7SmO3uDe1x6N8SYMXpl7clBa5vIFQYrc4ooB+aQ0H5YXjSm4g
	 RueV9nrAHFjqcuOcRvVbNo2CBO8FlugLO8hZ5RJde8f2hP5ovqhlW1Sxr4xEIYIA2t
	 zZ4x0de9OHHL40XoPHMkDmNyOPGYfT1DCHN19RHW0L+4j5DwZeplqepj7dxQTjbk0r
	 Tr48XsJX5QM7vrIKUuTLFiN31iuIOKkfvUpBV+zb0Y4jubC8VHP59ovElPJDi/vBom
	 ojeVd3u1jCe129jc/eiD1wCBDwBauPJIgVCo2qbxx75ZLoAxbPP4mcnDV9vvWbFFpG
	 dIw846sIHQPoA==
Message-ID: <sashiko-outbox-286522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] crypto: aes-xts: honor continuation requests in
 xts-aes-lib
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Ard
 Biesheuvel" <ardb@kernel.org>
In-Reply-To: <20261223175914.94137-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223175914.94137-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 18:12:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: stale AF_ALG ctx->state lets fresh IV bypass XTS tweak
  encryption
- [Low] crypto: missing Fixes trailer for commit 94efa0c9fb36
--

commit d50bad284b61c36f976382adeacd57b2534f1182
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> crypto: aes-xts: honor continuation requests in xts-aes-lib
>
> The AF_ALG skcipher interface marks continuation requests with
> CRYPTO_SKCIPHER_REQ_CONT.  The library xts(aes) implementation always
> passes cont=3Dfalse to aes_xts_encrypt() and aes_xts_decrypt(), so a
> partial AF_ALG recvmsg() that resumes with the next tweak stored in
> req->iv encrypts that tweak again and returns wrong ciphertext for all
> blocks after the first chunk.
>
> Honor CRYPTO_SKCIPHER_REQ_CONT in both the linear and nonlinear
> AES-XTS paths so incremental requests continue from the saved tweak.
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This fixes a bug in the library AES-XTS implementation.  Should this includ=
e:

  Fixes: 94efa0c9fb36 ("crypto: aes - Add XTS support using library")

> diff --git a/crypto/aes.c b/crypto/aes.c
> index 2d884ff8c6945..9b58443b3de9b 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c

[ ... ]

> @@ -592,13 +592,14 @@ static __maybe_unused int crypto_aes_xts_encrypt(st=
ruct skcipher_request *req)
>  {
>  	const struct aes_xts_key *key =3D
>  		crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
> +	bool cont =3D !!(req->base.flags & CRYPTO_SKCIPHER_REQ_CONT);
> =20
>  	if (unlikely(req->cryptlen < AES_BLOCK_SIZE))
>  		return -EINVAL;
>  	if (likely(skcipher_request_is_linear_lowmem(req))) {
>  		/* Fast path */
>  		aes_xts_encrypt(sg_virt(req->dst), sg_virt(req->src),
> -				req->cryptlen, req->iv, key, /* cont=3D */ false);
> +				req->cryptlen, req->iv, key, cont);
>  		sg_flush_dcache(req->dst, 0, req->cryptlen);
>  		return 0;
>  	}

[Severity: High]
Can honoring CRYPTO_SKCIPHER_REQ_CONT here (and in crypto_aes_xts_decrypt()
and crypto_aes_xts_crypt_nonlinear()) let a fresh AF_ALG IV bypass XTS tweak
encryption?

After a partial AF_ALG recvmsg() with MSG_MORE, algif_skcipher_export() sto=
res
ZERO_SIZE_PTR in ctx->state (xts-aes-lib has statesize 0).  If userspace th=
en
sends a new ALG_SET_IV or ALG_SET_OP control message, af_alg_sendmsg()
overwrites ctx->iv and ctx->enc without clearing ctx->state.

On the next recvmsg(), _skcipher_recvmsg() sees ctx->state !=3D NULL and se=
ts
CRYPTO_SKCIPHER_REQ_CONT, so aes_xts_encrypt() and aes_xts_decrypt() skip K2
tweak encryption and use the fresh IV directly as the raw XTS tweak.

This silently corrupts output on socket reuse with a new IV, and lets an
unprivileged user inject raw tweaks (an all-zero IV turns xts(aes) into an
AES-ECB oracle on K1 for keys loaded via ALG_SET_KEY_BY_KEY_SERIAL).  Clear=
ing
ctx->state when a new control message updates ctx->iv would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223175914.9413=
7-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
