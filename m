Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893983;
	b=xm8wU7fVa68sSCs33wUJJVQNQggNWeNXbA/r59HGu2YZZh+mFhrrIe8YPGyExXk+TIbr
	 oAcGD6IutXNxlG1i2LLaQXRQ6/P/hfsJES3/+xzHwBTb2runG7JwnoCP/pc90CFE6DBH+
	 CLWVu+dmjltMTtVtwKNGCblb3Siegj5lpIdPyLSQbtI4afGD4FxGjHksDxaVZaz15C4yg
	 Hk5y5zjPL4UXmjE0Ysg2b84gABPtBzf0VOB/BX66ZzHZqMgEFx/CwNaE4T1p9qPHJItOm
	 XB+V+OngwpM58k39hchCNKZE2moBZjhRQ/Vpy/0z2+TD5RoMQBuxOa7SKHmJTh0Uvxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893983;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=AxI/IOW/7Un+n5OmhuQ6teWP9uuKLd71kASzC79mhGA=;
	b=tDoN+aTLT8FBQH4US7kfbwdR1db7AXAAm2NlEkC+wXQo0IfVbglByTSK80LRtBmJh5pJ
	 SFL2n4lq8CIp1aQMfi4GqA4a29NDu1ZFCMR5KGDXmjAebCAAGXzG+Rt9ZXWTOmTujC1Aw
	 3jg9UVdyTdoRZCouPt6ZcCHGAEnwcb7Izv0NiZ8xeYG56fHmlD1A085Ay3yq/A3ntOGAm
	 Es3RfJ/Ejaj0OwazGn7HmcnDpW3q19bm1rGZCoAl/Hf6zXaVnwsWGoomcrKKW3K2YW/Qf
	 tfL/FFbZzc/PpMcMfIROgpnxOYyGGroG4V25RpHN5MvQHIcAbnkxiQpdNWJBolxztcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Li1Tm+m4;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89622606A31A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 09:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89622606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Li1Tm+m4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1110F1A1A0A;
	Thu, 10 Dec 2026 09:13:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DA821604ED;
	Thu, 10 Dec 2026 09:13:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7FFA811ED1CE5;
	Thu, 10 Dec 2026 10:12:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796893980; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AxI/IOW/7Un+n5OmhuQ6teWP9uuKLd71kASzC79mhGA=;
	b=Li1Tm+m4m4SbmjMresz9GVuXQFTugMS7ajTPZNHetDZ6cO8uETQEN6shYhdyCNb6ph/HKC
	w0hkHKt+wjYcltIxCRKlmR00DA5p3RHoGt007VaYV1r0FpRRipu+xp16YMufQjqu75vqsJ
	cqfoRfTQzqZVJnD2DYU7JnwgneaOI34TimurJbDTWMrN4MSmoW/NooYE5ZL2Ci+Ubox4Zy
	mqPIlqxcV2/+CIiEp5hZHqsy2Lqvu6B4q4bZgAe5+/aknoy/Z1PlwA9jWuEvL/56ri4Ifi
	8sbyuGg/SWwpNdqq95D2Kiplmv1d3zHnk1KZsSdsILaX7ZG/lzkiQzxTeel1qg==
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 10:12:55 +0100
Message-Id: <DNGXR4JE4B5P.35DC6K538Q9T2@bootlin.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Herve Codina"
 <herve.codina@bootlin.com>, "Christophe Leroy" <chleroy@kernel.org>,
 <linux-crypto@vger.kernel.org>
Subject: Re: [PATCH] crypto: talitos/hash - Use CRYPTO_AHASH_BLOCK_ONLY API
From: "Paul Louvel" <paul.louvel@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>, "Paul Louvel"
 <paul.louvel@bootlin.com>, "Herbert Xu" <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261209-talitos-hash-block-only-v1-1-3c9958bc5f17@bootlin.com>
 <sashiko-outbox-258868@kernel.org>
In-Reply-To: <sashiko-outbox-258868@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Wed Dec 9, 2026 at 3:02 PM CET, sashiko-bot wrote:
>
> [Severity: Medium]
> Should the ahash templates also set CRYPTO_AHASH_ALG_FINAL_NONZERO alongs=
ide
> CRYPTO_AHASH_ALG_BLOCK_ONLY?
>
> Previously ahash_process_req() retained up to one full block across updat=
e()
> calls because commit 5e833bc4166e ("crypto: talitos - fix ahash for multi=
ple
> of blocksize") noted that the SEC hardware needs data to hash in the fina=
l
> descriptor.  Without CRYPTO_AHASH_ALG_FINAL_NONZERO, crypto_ahash_update(=
)
> flushes block-aligned updates immediately and leaves a 0-byte final().
>
> On older SEC2 revisions (SEC 2.0/2.1), submitting a 0-byte final descript=
or
> risks hardware failures.  On both SEC1 and SEC2, block-aligned streaming

AFAIK, this bug only happens on SEC1 hardware, not SEC2.

> hashes (init + update(blocksize) + final) now take two hardware submissio=
ns
> instead of one, and SEC1 hits talitos_handle_buggy_hash() on every
> block-aligned message instead of only empty ones.
>
> Setting CRYPTO_AHASH_ALG_FINAL_NONZERO keeps the last block buffered in t=
he
> core and avoids needing message_size and padding_buf for non-empty SEC1
> messages.
>
> [ ... ]
>

If I remember correctly, Herbert told me that CRYPTO_AHASH_ALG_FINAL_NONZER=
O is
not compatible with MD5. Maybe the flag can be used for the other algorithm=
s
except MD5, but we would still need the code to manually pad and append the
message size in talitos_handle_buggy_hash().

Herbert, is there any way I can make this flag work with MD5? Maybe some cu=
stom
driver code in import/export function instead ?

>
> [Severity: High]
> Does keeping the driver-private struct talitos_export_state break
> CRYPTO_AHASH_ALG_BLOCK_ONLY when the core exchanges state with the softwa=
re
> fallback?
>
> When CRYPTO_AHASH_ALG_BLOCK_ONLY is set, ahash_prepare_alg() wires
> export_core/import_core to ahash_export()/ahash_import() and clears
> CRYPTO_AHASH_ALG_NO_EXPORT_CORE.  Virtual-buffer requests in
> ahash_do_req_chain() then pass raw state to crypto_ahash_fb(tfm).
>
> struct talitos_export_state is incompatible with standard core hash state=
s,
> and ahash_export() leaves hw_context unwritten past hw_context_size for
> MD5/SHA1/SHA224/SHA256.  This corrupts digests, hashes uninitialized stac=
k
> bytes, and can return -EOVERFLOW or corrupt req_ctx on re-import.
>
> Clearing CRYPTO_AHASH_ALG_NO_EXPORT_CORE also lets the generic hmac
> template wrap unkeyed *-talitos hashes and import generic ipad/opad state=
s
> into talitos_export_state.  ahash_export()/ahash_import() and
> halg.statesize need to use the standard core hash state format.
>
> [ ... ]
>

I haven't investigated this in detail, but this seems like a pre-existing i=
ssue
?

>
> [Severity: High]
> Can setting .cra_reqsize to sizeof(struct talitos_ahash_req_ctx) with
> CRYPTO_AHASH_ALG_BLOCK_ONLY break generic hmac() wrapping of talitos hash=
es?
>
> Because CRYPTO_AHASH_ALG_NO_EXPORT_CORE is no longer set, hmac_create_aha=
sh()
> wraps unkeyed *-talitos hashes at priority 3100, shadowing both native
> hmac-*-talitos (3000) and hmac-*-lib (300).  It computes parent cra_reqsi=
ze
> from alg->cra_reqsize (233 or 297 bytes after blocksize + 1).
>
> When hmac(<alg>-talitos) is allocated, crypto_ahash_init_tfm() clamps the
> spawned child hash reqsize up to HASH_MAX_DESCSIZE (365/369 bytes).
> hmac_init_ahash_tfm() then unconditionally fails its reqsize check with
> -EINVAL and leaks the spawned child transform and its module reference.
>
> With CONFIG_CRYPTO_SELFTESTS=3Dn, the broken priority-3100 instance
> permanently breaks all hmac(<alg>) allocations and leaks kernel memory on
> repeated attempts (for example via AF_ALG).  This persists even if
> talitos_export_state is converted to the standard core hash state format.

I haven't investigated this in detail, but this seems like an issue outside=
 the
scope of the talitos driver ? If I remember correctly, the core needs
.cra_reqsize in order to allocate enough memory for a block buffer with
CRYPTO_AHASH_ALG_BLOCK_ONLY at registration time.

Thanks.
Best regards,
--=20
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

