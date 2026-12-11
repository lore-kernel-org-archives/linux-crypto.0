Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007413;
	b=AVh+p407Apch5XyzEoX46xOlYlcEdKV3DuNLT8HwIc+bRKKzJSgYIhPPe+kxLoVzoqIk
	 8spMgWHbmpToH/cXJ5xGyLRNY/taYFkXcPsG6lQbxAvLTKNCKJkFkeMhRyhTNL0FeYwlq
	 tUFvH9CJGsKqyO2l9bTU5nMKVawT0B0Yiw1wotPjOKSpzBxJNxuXFAYQmQ3bPi0tk8MMl
	 7IEk7EvYbFcLPK7pDOCoAzLpIDE2By9+Gg+6gE9J8HFzDPbkNEtG3rOqrx1HielgRy8cm
	 MBTmvtIqaSfnZFNYqBdeeaonCbFksKprAJGTOWbuVArwI9mOL5fECeltUmltE23XOJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p4QtJVYOvi227zw8OkWLAFUiaVaw+4Hx4p449EL1Thc=;
	b=lEa2fCpUz1TrgSAgvpu3ocD2j56BpANBGTpDQXmlEuRV0OxjCygapvazXqf5LEVd69AK
	 SRA/iR2x6cRww//TWggZDXsiOtu/cAq85RBePpDFR/9ByLbhZ8eJyzCSMRP7gnNCVLxQg
	 hGv5BBIcaixHp9ZI3X7iSDpSKM6/0NzZlYeXohzRJ6+Aald/gDq/X7sz6eMJm2nI9kV45
	 HH+JhpPu+Y9Z1PhOYsqHudnvUf7nfJTHT9mkEiEbZyxUBOweRCfJsZ8n5TUvDAJWb54E/
	 VI5xRkN/19WnGfZCAKKA1uMpwa96mlJ8cZAJdD5smx//OUPRVwnsmvMSTo00L+CGwhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z91Vp3zT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B971C606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 16:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z91Vp3zT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB1A1F01563;
	Fri, 11 Dec 2026 16:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007413;
	bh=p4QtJVYOvi227zw8OkWLAFUiaVaw+4Hx4p449EL1Thc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z91Vp3zTOYFHKWUVYdG5tpNXsBAOzUEqCaXSKGJJ03f7XdHKevSiC/DmIs1PBwlYO
	 sL+5kPBvP1HMgQ60P/hpj/ZMqFo4fV9hIuAGOVX+fJtPW4t05c5XK7R6/S2zFyWBGX
	 ZTRAZITPhjlOkQXb3BFmdMXFvvuTbayYwXMHJP5f3FaJjLrH41PRilguNgHX8IkfEq
	 pUwYQ3/5FviTQzAYqFNneOwg60VdKW0aSNiVDZfjQew8ogNkzdNdxwAN/HXLMAGuEe
	 E5ntYJCL4yVAhzl5bVUvIHbf0RmPU/rdRLfegX1Wv1KaozHCEIJAIYHQpitIWqt9KK
	 +OsiP+9/Yv3yg==
Message-ID: <sashiko-outbox-263998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] crypto: skcipher - reject unsupported continuations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261211162643.1426847-1-foresthhys@163.com>
References: <20261209170407.632979-1-foresthhys@163.com>
 <20261211162643.1426847-1-foresthhys@163.com>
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
Date: Fri, 11 Dec 2026 16:43:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: skcipher: missing CRYPTO_ALG_SKCIPHER_CONT breaks
  arch/paes AF_ALG
- [Medium] crypto: algif_skcipher - missing iov_iter_revert() in
  _skcipher_recvmsg()
--

commit 7c2ff2a065a76ac6fea3f8814877b614d6c3d7dc
Author: Forest Huang <foresthhys@163.com>

crypto: skcipher - reject unsupported continuations

This commit adds a CRYPTO_ALG_SKCIPHER_CONT flag for skcipher algorithms
that support non-final and continuation requests, opts in the library AES
ECB/CBC/CTR and generic CTR implementations, and rejects partial requests
with -EOPNOTSUPP for unannotated non-lskcipher algorithms.

[ ... ]

> diff --git a/crypto/algif_skcipher.c b/crypto/algif_skcipher.c
> index 291dbd6989325..55a7adf8d9734 100644
> --- a/crypto/algif_skcipher.c
> +++ b/crypto/algif_skcipher.c
> @@ -137,6 +137,11 @@ static int _skcipher_recvmsg(struct socket *sock, st=
ruct msghdr *msg,
>  	if (ctx->more || len < ctx->used) {
>  		size_t excess =3D len % bs;
> =20
> +		if (!crypto_skcipher_supports_cont(tfm)) {
> +			err =3D -EOPNOTSUPP;
> +			goto free;
> +		}
> +
>  		len -=3D excess;
>  		iov_iter_revert(&msg->msg_iter, excess);
> =20

[Severity: Medium]
Does this error path leave msg->msg_iter advanced by len bytes?

af_alg_get_rsgl() has already advanced msg->msg_iter by len bytes, and
sock_read_iter() writes msg.msg_iter back to *to even on error.  On
io_uring IORING_OP_READ, __io_read() converts nonblocking -EOPNOTSUPP to
-EAGAIN and returns without restoring io->iter.

Since af_alg_poll() immediately reports EPOLLIN while ctx->used is
non-zero, the retry reuses the advanced iterator and either completes
with 0 instead of -EOPNOTSUPP or writes output at a shifted offset.
Calling iov_iter_revert(&msg->msg_iter, len) before goto free avoids this.

[ ... ]

> diff --git a/include/crypto/skcipher.h b/include/crypto/skcipher.h
> index 4efe2ca8c4d10..7792340e29437 100644
> --- a/include/crypto/skcipher.h
> +++ b/include/crypto/skcipher.h
> @@ -377,6 +383,21 @@ static inline struct skcipher_alg_common *crypto_skc=
ipher_alg_common(
>  			    struct skcipher_alg_common, base);
>  }
> =20
> +/**
> + * crypto_skcipher_supports_cont() - check partial request support
> + * @tfm: cipher handle
> + *
> + * Return: true if @tfm supports non-final and continuation requests.
> + */
> +static inline bool crypto_skcipher_supports_cont(struct crypto_skcipher =
*tfm)
> +{
> +	const struct skcipher_alg_common *alg =3D crypto_skcipher_alg_common(tf=
m);
> +
> +	return (alg->base.cra_flags & CRYPTO_ALG_TYPE_MASK) =3D=3D
> +			CRYPTO_ALG_TYPE_LSKCIPHER ||
> +	       (alg->base.cra_flags & CRYPTO_ALG_SKCIPHER_CONT);
> +}

[Severity: High]
Does requiring opt-in CRYPTO_ALG_SKCIPHER_CONT break AF_ALG streaming for
arch-accelerated and hardware ECB/CBC/CTR/PAES drivers?

In crypto/aes.c, ecb/cbc/ctr-aes-lib only get priority 500 on x86 and
RISC-V and 110 elsewhere.  On ARM64, ARM, PowerPC, s390, and SPARC64,
skcipher_bind() selects higher-priority arch skcipher_alg drivers (such
as arch/arm64/crypto/aes-glue.c) that omit CRYPTO_ALG_SKCIPHER_CONT.

The same affects cbc(paes) drivers (such as arch/s390/crypto/paes_s390.c
and drivers/crypto/caam/caamalg.c) and arch/hardware non-AES ECB/CBC/CTR
drivers.  AF_ALG MSG_MORE, short recvmsg(), and multi-chunk receives now
regress to -EOPNOTSUPP on those platforms unless those drivers opt in.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162643.1426=
847-1-foresthhys@163.com?part=3D1
