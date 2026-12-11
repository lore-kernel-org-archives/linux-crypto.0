Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992147;
	b=4uhz019gASU87QN3moW9aOwO1Dryjsw0NVEGZcQ7B/kYEMoXoBs2n6olwERrkhNgcDVs
	 H17/oqweWsIQ6pyr4U1l+f6tMDz8/htq10ioo6qFpurOaYXRYQ9Nq+4zSVfEaWnQ27g3r
	 3XWsowwSbDdRtH1tqkgaISqahJdIVuDaReVhUaSr14AxpMAeHLzZH0n3E2/NCj5Qy4J4w
	 Q/83Rgy3tgw+A6ff+2qanJuGsIJ/Vs+b0Ocb4wLe/3vJIssl5zKjPv5i8OixJG4b3NVfH
	 1cRxr07YLUvQ9KJvdW/Co+YFEsYfurDGqTaT8TEv56fyJD9T2Cm7bDTkp/QQKDaRJxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992147;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0vUj8Lsb6C+TitW5/oPkejHDXrI138oKC4oCTTTIwTg=;
	b=npfz7qzGhjEH3RdU0NSpQLqUcso0GDq3wnTm76Yxt9Iu/5SVQJ7UM15TtzKGlpszBGgl
	 4Am8L5wNRt1nTIdeQpLqsBy5s2Y8GMV9OXwFE7JIdSNjimhJlUvyFpmUMPkj5HTH1+ymO
	 S6llAaeHniwYfKIRtIJCYs7uJ41tTD82SV3kqK5Yy8Zu6aCMhUSjefSVWbXGsDcMlPVdW
	 sQPOCeTolCqY6mlbapANbikfLtMv7hi6m2J2d9qaUSD9e9ARxabvst8UQn/ce/tfu6QEI
	 b89HGiOPyfn2poMQIe+xMCUlC+C+OE2R8FUx8Zl3E+mT5kVPtzR9JZbDXo+4ElhdJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=fwI47dux;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7B8606A31A;
	Fri, 11 Dec 2026 12:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=fwI47dux
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=0vUj8Lsb6C+TitW5/oPkejHDXrI138oKC4oCTTTIwTg=; 
	b=fwI47duxPZLXJHAdqyxN+QppcjqrLJD1mjB18pMSMbelH7j2X5goUL1yKWDv/X5zr2H104IoaCy
	ygdHnGDuMEbSkX62KGABzUqvxp/UtbM6WCzGgMLuiqlL6cSMREmXVot89jTm+oDc6WhrH8MLUOYzg
	EDfQWz1T3DZEV8IfMtgJlvZvwpuOvMAYZdjFQ69wIK7M5GKwETdiO4MBsyfuUegYzX2LRwTF+K5CD
	RarvZfb+EYsN8XyCzLQn4m3gTSvS2IaW5NpiNH2DiYM7nEN4l9ic5GhkHSPw4lGjlrRuSfyaydt32
	sJGd2l7s9EaB7YSHeZrR/M5EWmUCCatSGaAg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzkF-0000000835r-2g6p;
	Fri, 11 Dec 2026 20:29:04 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:29:03 +0800
Date: Fri, 11 Dec 2026 20:29:03 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: crypto4xx - fix double-free in
 crypto4xx_destroy_pdr()
Message-ID: <axvsjynVE4YOJFfM@gondor.apana.org.au>
References: <20261205015633.1478657-1-0xbeac@gmail.com>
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
In-Reply-To: <20261205015633.1478657-1-0xbeac@gmail.com>

On Sat, Dec 05, 2026 at 09:56:33AM +0800, Yuansheng Yang wrote:
> In crypto4xx_build_pdr(), if kzalloc_objs() fails for dev->pdr_uinfo,
> the error path frees dev->pdr via dma_free_coherent() and returns
> -ENOMEM without clearing dev->pdr to NULL.
> 
> Its sole caller, crypto4xx_probe(), jumps to err_build_sdr: on error
> and invokes crypto4xx_destroy_pdr(), which checks if (dev->pdr) and
> frees the same coherent DMA buffer a second time:
> 
>   DMA-API: crypto4xx: device driver tries to free DMA memory it has not allocated
>   Call Trace:
>    check_unmap
>    debug_dma_free_coherent
>    dma_free_attrs
>    crypto4xx_destroy_pdr
>    crypto4xx_probe
> 
>   Trying to vunmap() nonexistent vm area
>   Call Trace:
>    vunmap
>    dma_direct_free
>    crypto4xx_destroy_pdr
>    crypto4xx_probe
> 
> Remove the redundant dma_free_coherent() call in crypto4xx_build_pdr()
> so all PDR cleanup is handled uniformly by crypto4xx_destroy_pdr() on
> probe error, matching commit 746c908c4d72 ("crypto: crypto4xx - fix
> double-free in crypto4xx_destroy_sdr").
> 
> Fixes: 5d59ad6eea82 ("crypto: crypto4xx - fix crypto4xx_build_pdr, crypto4xx_build_sdr leak")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Cross-compiled for PowerPC 44x (ARCH=powerpc) with W=1 (0 warnings) and
> verified on v7.4-rc5 in QEMU sam460ex (canyonlands.dtb) with
> CONFIG_KASAN=y, CONFIG_DMA_API_DEBUG=y, and fail_page_alloc injected on
> dev->pdr_uinfo allocation: before the fix, probing fails with DMA-API
> and vunmap double-free warnings in crypto4xx_destroy_pdr(); after the
> fix, 10/10 failed probe iterations return -ENOMEM cleanly with 0 errors
> or warnings.
> 
>  drivers/crypto/amcc/crypto4xx_core.c | 7 +------
>  1 file changed, 1 insertion(+), 6 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
