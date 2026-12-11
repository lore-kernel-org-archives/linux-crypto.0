Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989093;
	b=UVo/u1k7JoKhqxg5YktjtrhldbNOT18ROpWIrMxH1yeQgacdZwJavP1m5Qnt97zxGZxR
	 YCXAKfqDpke+D4sLDfiqU9tiDa1qyY25U1rpwKBWvVxraaaO613UqBDCKvDDaeVlt4MFH
	 anU/z071UjLTIV4kHullK1tgeAUuDlBJ9q/j1ajM7+no/Klx3JP56Yddgxat4gIAzBNfU
	 +NpVKgv90tR7sKNkKj3FrCvcvqvvRtDXqtvfOhj0Jujsrht8k19lrGFq1MAKX4lPzUjlU
	 5XYcE3f+GSVJPt9xejdKL9Cf8whdmw/cuHpiYg31Q2AGLvP+UVyXaXe8hhlcVuxuIlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989093;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ml9SPYHC96BrHnuz7gA8muEakJEr3NjHolEgFQ6QYh8=;
	b=kfZi8v+BiwvLPdosT81K7dsLLPTDrIXtHEhhRTm0js7zt9miDzg+G57Vhu+hKtxHbA/n
	 LTdW0Le4kJn3n4w+KBKJ0gNCuT/8omECIa9DJoLDKd8eenr8uiEjUD36XXdi8Cnr9Q6Ft
	 71oAsumtE1WZ/Q4cOOwTT2QTFF0pocgQn3U7Av5W2c9cXLSPjs1PVUc0uS+MegyklMLuK
	 BUYtgrNz3lo+XQIRCrINTQHmOWpNHaLyfWhrNetXd1uHZUt/jxS8yzZBaJxVV3BOnpspH
	 j21FGqcydxDQW2OPdVstVWe17v1zKeVu4TOGReZTvpoQWb3YK/2k/OwI85qS8ESiSqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=rDS9t0KX;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4120606A31A;
	Fri, 11 Dec 2026 11:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4120606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=rDS9t0KX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Ml9SPYHC96BrHnuz7gA8muEakJEr3NjHolEgFQ6QYh8=; 
	b=rDS9t0KXCIxueeg8BlLxKWY4+1Bjr6oL+/H+EU66Ura5mmf88aOPdLuwKirzIv8Q8WQhP+bx01M
	naumBGod04RzSxdufWBVXjipsAC17aDs6+ESe1JrXThC8XmKuo/bhC4rjwIHwGoYMO4KT/bI7nZ2G
	stAVS4kEWe4bVGHIlNWgn37vT6RHOWpZ/qaa+dmn3WzmUlp0deypR5USai6xWCIFUKoVNIwuu4Vs+
	LjrPgivs9vJhBVaDvLjkcOvfkB/gUqX+M/bRzS82Lvr/msKuha+tA7YYzeAvgfxRK7cYfbVlAlOdv
	1DdD3Iz2H9phGmd75FVLDtNGIXetxGeSPcPQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbywq-00000008216-1mav;
	Fri, 11 Dec 2026 19:38:01 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 19:38:00 +0800
Date: Fri, 11 Dec 2026 19:38:00 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: aousherovitch@rambus.com
Cc: Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>,
	Joel Wittenauer <Joel.Wittenauer@cryptography.com>,
	Thi Nguyen <thin@rambus.com>,
	"David S. Miller" <davem@davemloft.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v10 4/5] crypto: cmh - add AES skcipher/aead
Message-ID: <axvgmBk1rv7MQAXt@gondor.apana.org.au>
References: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>
 <20261201-cmh-b4-a-v10-v10-4-400aeae79195@rambus.com>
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
In-Reply-To: <20261201-cmh-b4-a-v10-v10-4-400aeae79195@rambus.com>

On Tue, Dec 01, 2026 at 02:32:50PM -0800, Alex Ousherovitch via B4 Relay wrote:
>
> +	/*
> +	 * Linearise input from scatterlist.  cryptlen is user-controlled up
> +	 * to CMH_AES_MAX_CRYPTLEN, which can exceed KMALLOC_MAX_SIZE, so use
> +	 * __GFP_NOWARN: an oversized request fails cleanly with -ENOMEM
> +	 * instead of splatting the page allocator.
> +	 */
> +	rctx->in_buf = kmalloc(req->cryptlen, gfp | __GFP_NOWARN);
> +	if (!rctx->in_buf)
> +		return -ENOMEM;

This should go to the software fallback on failure.

Ditto for any other failure in the driver.

> +static int cmh_aes_aead_init_tfm(struct crypto_aead *tfm)
> +{
> +	struct cmh_aes_aead_tfm_ctx *tctx = crypto_aead_ctx(tfm);
> +	const struct cmh_aes_aead_info *info = cmh_aes_aead_get_info(tfm);
> +
> +	memset(tctx, 0, sizeof(*tctx));
> +	tctx->authsize = info->maxauthsize;
> +
> +	if (info->type == CMH_AES_AEAD_CCM) {
> +		struct crypto_aead *fb;
> +
> +		tctx->ccm = true;
> +		fb = crypto_alloc_aead("ccm(aes)", 0,
> +				       CRYPTO_ALG_ASYNC |
> +				       CRYPTO_ALG_NEED_FALLBACK);
> +		if (IS_ERR(fb))
> +			return PTR_ERR(fb);
> +		tctx->fallback = fb;
> +
> +		/*
> +		 * The fallback subrequest cannot go on the stack: the generic
> +		 * ccm template's request can exceed MAX_SYNC_AEAD_REQSIZE.
> +		 * It is placed after cmh_aes_aead_reqctx and PTR_ALIGN()'d to
> +		 * crypto_tfm_ctx_alignment() in cmh_aes_ccm_fallback().
> +		 * Reserve that alignment as slack so the aligned subrequest
> +		 * still fits within the request context even when
> +		 * ARCH_KMALLOC_MINALIGN exceeds the struct's natural alignment.
> +		 */
> +		crypto_aead_set_reqsize(tfm,
> +					sizeof(struct cmh_aes_aead_reqctx) +
> +					crypto_tfm_ctx_alignment() +
> +					sizeof(struct aead_request) +
> +					crypto_aead_reqsize(fb));

There shouldn't be a special case for CCM.  Either fix the
infrastructure so that the same scheme works for CCM as it does
for every other algorithm, or just drop CCM.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
