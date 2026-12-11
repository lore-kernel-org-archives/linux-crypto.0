Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991861;
	b=qYkpD7LqtfsHsITLQ1qgnwHy8BGfgm46JB+XS9a9OAeIp/bQ2Ga38PSgkuR+zICo2m81
	 UOfyOMsMKorRmx/40K1tYTbcqAsRCAJI4T4zD/Se9rpJQ2OMRYzXiqs2SL87Ecfm42tq0
	 g78YMPA927rqpxbb1v0SMw2JmsyWjTdDmWB+yPO4416/GUAq0LZK2cftFudcse2pk7l/r
	 +vh9AF/uZYmi5o8inrbyg97cwMS4YOSi9FfzeqgBo9LPfJT43KfWkcy1wuIhZlAmb7Xeh
	 fAAQZokqJSiin71UdeTIeES2CmEtqyvh9yeVMqwumLR9dADcmBmJAOkHm4FcbyQaIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991861;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+DOnsZznwH7nsXfTafOZlGt/tnFl6C28iJIjdzvyljU=;
	b=ZOZeBfrIABtpaCe4shd8v0rh5Ts/Di+j5dJ5q37k39ZDhL53FpybqGGd36X6iKI6LC7M
	 a7LU0JduwbGlVq8x9DIo+UOwlYHoMjotRuyHUpUxw9AnrqrdVKJZBXfekQuzL6D7GUVkD
	 ZF2G0rfdSbSNPyg2OQoZU3+48mdJUev3UaOTzcM30rbrypP9jj0t06kt4Wj1YhieINlrj
	 RnplEp9y0IeFk1b6yQy25NJ4wKR3CcAREVyPPSiUirKcHu70bw692HcFOB0GTkTfZ3yC2
	 YrHNe2zSiez3HUEKCzuD5Um5Gdyq+f6WY+Mvs+RtDSNuQg1nKeKPmwYPEtWIdZ19Mbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=cycEr3l6;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9A1606A31A;
	Fri, 11 Dec 2026 12:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=cycEr3l6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=+DOnsZznwH7nsXfTafOZlGt/tnFl6C28iJIjdzvyljU=; 
	b=cycEr3l68KpEn4PhKT13IZY0XKRaC1zz7u6CgxB4N3bSF+M/gOMpyEpHHKXez6aQ+6wdRQrnGeU
	VkSpAZoXMUkro9jUhoZwvF20GJy6yWLgHgTHyp8mGNZdAT2PZvbW1t9+jQ9m0TMsAVZwDIRaIy/2y
	+hhXQRkLj72q2dhRFU2H+ezK9b2RLjRTaLyJnC17tBxzW4pfKvmrg5SemWi09h46WhBukQgOiyJMh
	m88339GqSiBxzKd0Q5zeXUOKkaOhl0MOdqyJ4IHjSqNjF0v9Euk5QG58KZAXhn4SEVT8NENIlZdMZ
	ltec4AqpIPzVB6CGVpZBMUEbJjlrgFVC8w2w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzfd-000000082uI-2Nzv;
	Fri, 11 Dec 2026 20:24:18 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:24:17 +0800
Date: Fri, 11 Dec 2026 20:24:17 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Bruno Meneguele <bmeneg@redhat.com>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	davem@davemloft.net, ebiggers@google.com, stable@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH v2] crypto: algapi - add REQ_VIRT to shash/scomp type
 check
Message-ID: <axvrcaN5Lzljw9M_@gondor.apana.org.au>
References: <20261203223149.71733-1-bmeneg@redhat.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203223149.71733-1-bmeneg@redhat.com>

On Thu, Dec 03, 2026 at 07:31:49PM -0300, Bruno Meneguele wrote:
> Since commit 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API"),
> crypto_ahash_init_tfm() allocates a fallback for every async driver by setting
> the CRYPTO_ALG_REQ_VIRT flag in both type and mask.
> 
> However, templates like cmac, xcbc and cbcmac validates the request with:
> 
>   crypto_check_attr_type(tb, CRYPTO_ALG_TYPE_SHASH, &mask)
> 
> which compares the whole flag word, including the previously set
> CRYPTO_ALG_REQ_VIRT flag, and fails with -EINVAL in the current code because
> REQ_VIRT flag is missing from 'type' during comparison.
> 
> The error propagates to crypto_ahash_init_tfm(), even before a driver's own init
> runs, causing the driver to fail on its self-test.  For instance, on NVIDIA
> Tegra:
> 
>   alg: hash: failed to allocate transform for tegra-se-cmac: -22
>   alg: self-tests for cmac(aes) using tegra-se-cmac failed (rc=-22)
> 
> Considering shash and scomp algorithms always carry CRYPTO_ALG_REQ_VIRT, add the
> flag to the type for those two directly, so the check validates every template.
> 
> Fixes: 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API")
> Cc: stable@vger.kernel.org
> Suggested-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
> ---
> v2: moved fix into crypto_check_attr_type() instead of each shash template
> v1: https://lore.kernel.org/all/20261203210119.42352-1-bmeneg@redhat.com/
> 
>  crypto/algapi.c | 4 ++++
>  1 file changed, 4 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
