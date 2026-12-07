Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611073;
	b=AVgEa+eAKTozExhaO2uLHU2zHp147XpjhzTZBSlP3orURspqg6HTL14tvuOan2hgTbO4
	 SgfLCod4jWbhBcbGEQAhNzCUK+Nd9LYZY4Oy5ZP6/OOYg3ITeVk/lBBlBgkzxlKt46qTR
	 Txk42BPtsBvR6t/p/PrkJSPr6cVs4BuK6t/LEnKqFbmHOcmZLA7ehc9PZoV2zSj+QgDAm
	 ahe0TPIDBu4a8rdrBblBXSS3IvMHJ/2DjwPDxyS+g737ly1aL8l7hKv7MD9TBG0qWO7wx
	 /0h2ir5+Wz8+m+4NIjWUU7AGFSL6zVYRpyGAgVGlGgGd2ZvhPEzXGCWvsNHEV1CZj7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611073;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jZrxZLzYw89KRd2tNiFxDPTa2Tv4I2g1CWNfV39SA0Q=;
	b=C7eG8rnNoqG0m95Y311Eo9eh2AUOuIr1KbcZxtjfwsOYcVSTT7Z2uEYNv20h7nC92qm8
	 K9Ip3vubCWsxVwWCsj/sWXDq5ATtSbMjHRzI1fIiLjsV8N2NEnCog/d3ybIkikM0m8k+Q
	 FcCQwl1vX/8w/X/XrvzC59WEwAfcbvJbfN//2s27AjHgfbCM7SH4pwv9L1gmTfoG9fRp1
	 GwLaIwJ/gZUVxpwyngTtkl5y0nEZZrYFWoDlIOgEnWkSBduSj+Yn18chAZ7MDsfcOZcwH
	 2G3R23kS7IqyzavNtXVsSKlE4AI84bmE7Gp1o/QG654xAj5oKH3UpF/M+bivoNnQxrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=joaO291M;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F30606A31F
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 02:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=joaO291M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=jZrxZLzYw89KRd2tNiFxDPTa2Tv4I2g1CWNfV39SA0Q=; 
	b=joaO291MOlDdyQKxQIyg/d1FdqPHEG75KLe3x/HTQ73ZpxSaj19ON4AzFtcWfQC8cGPgdJrGg3/
	OoEV0yGPvJQ5Y92qwudL6hqTvKbd5eTDP67C4V0+996VIrRLYs2OIypH/FlEUDNs0ITe7DwSMd162
	KN6J37bg77FwVvvZ2tM6arn3SkHQwoOkKlcpvkpnZuUuDtne/bafbn4WO7E9Xbc+234+w1kQBjI3+
	qHnV8jQukQLM0q0ZbD7q0sWPWnhOC45yeR1FTmbcCw6MU0XkRI9Pt3IlBG1c6Sr7Qgy2MZ1hx2HGp
	0wMV8AaZu8lLgxgWX0x3S/84iyk0msY5JzRA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaObl-000000067sp-29pg;
	Mon, 07 Dec 2026 10:37:42 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:37:41 +0800
Date: Mon, 7 Dec 2026 10:37:41 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	Laveesh Bansal <laveeshb@laveeshbansal.com>
Subject: Re: [PATCH] crypto: adiantum - Eliminate slab memory allocation in
 setkey
Message-ID: <axYb9VXF7qAe49Bj@gondor.apana.org.au>
References: <20261125013553.94480-1-ebiggers@kernel.org>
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
In-Reply-To: <20261125013553.94480-1-ebiggers@kernel.org>

On Tue, Nov 24, 2026 at 05:35:53PM -0800, Eric Biggers wrote:
> Instances of the adiantum template are some of the only skcipher
> algorithms that allocate slab memory in their ->setkey() function.
> 
> This is causing a problem for blk-crypto, which sets a key while holding
> a lock that can be taken during direct reclaim.
> 
> That case will be fixed by using memalloc_noio_save() to make the
> allocation inherit GFP_NOIO
> (https://lore.kernel.org/linux-block/20261123181408.62972-1-laveeshb@laveeshbansal.com/).
> Regardless, there's actually no need for adiantum_setkey() to allocate
> memory.  The only reason it did so originally was because "nhpoly1305"
> was a separate crypto_shash algorithm, so the big NH key array was
> hidden behind an opaque pointer.  However, that's now been fixed.
> 
> Eliminate the slab memory allocation in adiantum_setkey() by:
> 
>    (1) Making it generate the derived key material in adiantum_tfm_ctx,
>        in the same memory where the final converted keys end up anyway.
> 
>    (2) Moving the skcipher_request, scatterlist, and IV to the stack.
>        For safety, ensure the CRYPTO_ALG_SKCIPHER_REQSIZE_LARGE flag is
>        not set (though xchacha12 and xchacha20 don't set it anyway).
> 
>    (3) Deleting the crypto_wait object, which was unnecessary.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  crypto/adiantum.c | 81 +++++++++++++++++++++++++----------------------
>  1 file changed, 43 insertions(+), 38 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
