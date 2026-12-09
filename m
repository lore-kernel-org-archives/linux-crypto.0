Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837527;
	b=v7UF85DrSb6gewbFUwHrd7GcQa6TeLquc2xEp5TWyTVIlDrP4TKJZaYSrGHkduDrWE8v
	 Cb/+qI7xMBJ09MoXO3KECSIHgGSXe1fAkWMq+ibUmL0R2ge7BQlJWFBlEPpsAeC9j8Frn
	 HCKJgiLGxyMYhdn6UyfoGJt0V+tB2GGCj1lB/ox44Q3/CBLUhLBlT5kkrkytJyZ5oVqqq
	 WYL1jAWwsR4Xq9Zzm9l4I6Xu2IxBnVEmDJ0a4OIgXr2GOBzBsb84ZTFOnDcNDSSikbQNI
	 BFctQTuKldYHbCEhmwrlLaVVG2ZJu0ftsL8oBOQ7xMUb2o09Exm7lgfK+RbhsbpdilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zpnv5CnJJkq1QRbOGmQUK/w2X5ja33bEUmJihsGnIyk=;
	b=5ajoXZfRlI5ZqXfiURe9FbQSzMGILFRkQMq/W7HPtYfduO+muOt/liScEH2Dl/i49xO+
	 GwLz+kVutHoh6vN54SmxW8HUQCbN6QV9655Czgx+5hyC3Dtiu/z6qHdJYeXoyT7lAlipX
	 KuA+WHvJwDBGPgvTG1E+EhzvtkTJtBACvZPutlNXMeMOvpUi7zipV55UuYgZ1PdNDunk5
	 O1SXnbZZ9YZfvcRGxtLcctbdJVfMu0CwaqoKaG04p9bZjH3F4HxUf5OBraYNtBs/P4sEp
	 YlisTYRUA0a0RHj1ej8pqvBS+uZy/UXecm2pNmPVPodtaOiXTqbVEr2zHETZdt1C8QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5PoBnb2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E659606A688
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 17:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5PoBnb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69F41F00A11;
	Wed,  9 Dec 2026 17:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837527;
	bh=Zpnv5CnJJkq1QRbOGmQUK/w2X5ja33bEUmJihsGnIyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T5PoBnb2VNCcExd9htBkGxTd3bmzcPfEsDCGkI/d3GfHM//G5IH39VSYHYGkHDEiT
	 rvrsOZvpbq7rXpVUEijbQ04wy/trugiDHMntPmgSEzYjpW1Lz3kwB2U77SEEMWY/vC
	 +KemAvgdNHNJZzbkMXcl+pWw1pNyCS6HCnxghDROmvkoEwuZ6gN07ZrG436ZqFVAUb
	 xFsuStvXd+s0aW6lY4WE2wh7fD5PkWmzPjTRxFVSTR1bwOaFI9B8IyAr/TSv+qSxTF
	 +tNXc0SYctIf1zWkJtjuNsBwz2Ae54uo/J5Eaxo6k+4+3B+C5xQzDw2RXVQnqXzTHA
	 iAwB7EIq4anmA==
Message-ID: <sashiko-outbox-259284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: aes: honor continuation flag for XTS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>, herbert@gondor.apana.org.au
Cc: "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261209170407.632979-1-foresthhys@163.com>
References: <20261209170407.632979-1-foresthhys@163.com>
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
Date: Wed, 09 Dec 2026 17:32:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: stale AF_ALG ctx->state causes raw XTS tweak injection
  on reuse
- [Low] crypto: commit message misdescribes unpatched XTS tweak failure
--

commit 0cfc88031e78ff1670c05f33b6b21a19b8a9484f
Author: Forest Huang <foresthhys@163.com>

crypto: aes: honor continuation flag for XTS

This commit passes the CRYPTO_SKCIPHER_REQ_CONT request flag as the
continuation argument to the AES-XTS library helpers in both the linear
fast path and the nonlinear path.

> The second AES block is
> therefore encrypted with the initial tweak instead of the tweak advanced
> from the previous continuation block.

[Severity: Low]
Is this description of the unpatched behavior accurate?

At the end of the first chunk, aes_xts_crypt_nocts_blockbyblock() and the
arch XTS backends overwrite req->iv in place with the advanced encrypted
tweak.  Passing cont =3D false on the next chunk does not reuse the initial
tweak; it encrypts that advanced tweak a second time under key->tweak_key.

[ ... ]

> diff --git a/crypto/aes.c b/crypto/aes.c
> index 9508a975d8eaf..d6c639a9d5aef 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -549,7 +549,7 @@ static noinline int crypto_aes_xts_crypt_nonlinear(st=
ruct skcipher_request *req,
>  	u8 tmp[2 * AES_BLOCK_SIZE] __aligned(__alignof__(long));
>  	unsigned int main_len =3D req->cryptlen;
>  	unsigned int tail_len =3D main_len % AES_BLOCK_SIZE;
> -	bool cont =3D false;
> +	bool cont =3D !!(req->base.flags & CRYPTO_SKCIPHER_REQ_CONT);
> =20
>  	if (unlikely(tail_len)) {
>  		/*
> @@ -583,7 +583,9 @@ static __maybe_unused int crypto_aes_xts_encrypt(stru=
ct skcipher_request *req)
>  	if (likely(skcipher_request_is_linear_lowmem(req))) {
>  		/* Fast path */
>  		aes_xts_encrypt(sg_virt(req->dst), sg_virt(req->src),
> -				req->cryptlen, req->iv, key, /* cont=3D */ false);
> +				req->cryptlen, req->iv, key,
> +				/* cont=3D */ !!(req->base.flags &
> +					       CRYPTO_SKCIPHER_REQ_CONT));
>  		return 0;
>  	}
>  	return crypto_aes_xts_crypt_nonlinear(req, /* enc=3D */ true);
> @@ -599,7 +601,9 @@ static __maybe_unused int crypto_aes_xts_decrypt(stru=
ct skcipher_request *req)
>  	if (likely(skcipher_request_is_linear_lowmem(req))) {
>  		/* Fast path */
>  		aes_xts_decrypt(sg_virt(req->dst), sg_virt(req->src),
> -				req->cryptlen, req->iv, key, /* cont=3D */ false);
> +				req->cryptlen, req->iv, key,
> +				/* cont=3D */ !!(req->base.flags &
> +					       CRYPTO_SKCIPHER_REQ_CONT));
>  		return 0;
>  	}
>  	return crypto_aes_xts_crypt_nonlinear(req, /* enc=3D */ false);

[Severity: High]
Can honoring CRYPTO_SKCIPHER_REQ_CONT here let an AF_ALG caller skip tweak
encryption and inject a raw XTS tweak via req->iv?

xts-aes-lib leaves statesize at 0.  After a MSG_MORE sendmsg() and partial
recvmsg(), algif_skcipher_export() calls sock_kmalloc(sk, 0, GFP_ATOMIC),
which returns the non-NULL ZERO_SIZE_PTR and leaves ctx->state set.

If the caller then ends that stream with a zero-length sendmsg() and starts
a new message with ALG_SET_IV, skcipher_sendmsg() -> af_alg_sendmsg()
overwrites ctx->iv while leaving ctx->state set.

On the next recvmsg(), _skcipher_recvmsg() sees the stale non-NULL
ctx->state and sets CRYPTO_SKCIPHER_REQ_CONT on the new request carrying
the fresh raw IV.  Passing cont =3D true skips encrypting req->iv under
key->tweak_key and uses the user-supplied IV directly as the XTS tweak.

This corrupts output on socket reuse and lets an unprivileged user turn
xts(aes) into an AES-ECB oracle with an all-zero IV, bypassing the tweak
key even for non-readable keyring keys loaded via
ALG_SET_KEY_BY_KEY_SERIAL.

Safely honoring CRYPTO_SKCIPHER_REQ_CONT requires clearing ctx->state in
AF_ALG when a new IV or operation is set, or storing the encrypted tweak
in private export/import state (statesize =3D AES_BLOCK_SIZE) rather than
user-writable req->iv.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209170407.6329=
79-1-foresthhys@163.com?part=3D1
