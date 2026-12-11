Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992042;
	b=b8damIBJF85RWEVP+74EBnWlJCOUxgVvNPMWioWFjW63Db3Zskj8s1lBY8NHYXDM4/yp
	 hlWDpcaK9GdN1IOkFlA7vZ4JU9XSKUc+SlI0PQVpXAJ411Q8bfK/N0atFRr90HbGFzhnF
	 DQNwZD7TdKA7YiH+HzG7f5yiUwlSBjFLkKx0UfJVeflT7CgB5WGFXkJM0l/qQBsU6x+2P
	 jOyzpiayG5sdX3WelI10sOeN/DaHPzHDzI1wnaDEEPpuH1qjQHtRQtv2aW4I0WuI+i3rf
	 ej9KJHOWLfjdv53q5mbjNOXUqi6loqlOV1XKp4qHCR7m7OyBO4CR1N0iX32Z5rEhLlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992042;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VsNKBFuwoVXq3zzDfINw2GBvoC+Q8ouxF2nS7Fa8qu0=;
	b=VJhbNMXVZ32BFu4nVSFoEdwd5JYlPpW21XrmLcgTI/a0jA22OM29ZnfFMLw4xx12dBfN
	 jgf6f3ciNyXxNvo2XrQ6rMSOit6Zh5eOCIc/K53BJuBiS7Ml1KtCW7k+xgzpWLFf6CUit
	 PFzUOntL7QprYMPpeaGnlucJaj4eUfqrtfXE1e/EIba3Gorf97DtkY1SLYzV+8nVcBwQ/
	 KJDIC4FlAnPX0IfSEicGAwZbtbBtZfrFgRi18xf/9oAVxuE9813I2TMpLHSc7pAYu5wtA
	 zr99xvqVskEmtCOyxUH1uY50bzjqxoPBY/IuU4/QVc08dfsgPAALaGLv3RMVZjeHIzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=dCc7uRpI;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5626B606A31A;
	Fri, 11 Dec 2026 12:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5626B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=dCc7uRpI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=VsNKBFuwoVXq3zzDfINw2GBvoC+Q8ouxF2nS7Fa8qu0=; 
	b=dCc7uRpIzZ43how6yA8OeLygWpuFKM6UPTiTDxU00yo3PQ33dp0F4Z6CI/ko1N6uqHFVg2mrmN5
	D6TA2K5UfeiseAISMkJB6HWHHIoBA+hMwneJQtckWal9o6UPvd8EsjGAS9X8cqGdfnmMTwnHpq9ER
	V0A2YFhlYJFgAOyzgqQ+0GVBJ9Oojx+RyIzCc8Bh4RC+iVOBmICdCYq2/SkF+rXizHDxMXAzik58u
	4aI1SV3H0fBmaJTVUDvJ4PpGgd5E+k3sKq1eNAsp4hEAe9SPM4K+FbW25Qu24HCOnWnpjvNeizM3H
	8R5pUrTCtIrnAxKHfccmA8nrjr17bLSvyxAQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbziX-00000008304-21MM;
	Fri, 11 Dec 2026 20:27:18 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:27:17 +0800
Date: Fri, 11 Dec 2026 20:27:17 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: davem@davemloft.net, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] crypto: scomp - Bound the single-page source scratch
 buffer
Message-ID: <axvsJc3ePXZVUDic@gondor.apana.org.au>
References: <20261204081833.32720-1-fangxy@xiaopeng.com>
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
In-Reply-To: <20261204081833.32720-1-fangxy@xiaopeng.com>

On Fri, Dec 04, 2026 at 04:18:33PM +0800, Fang Xieyan wrote:
> When a non-virtual source scatterlist cannot be mapped directly,
> scomp_acomp_comp_decomp() copies it into a per-CPU scratch buffer that
> is exactly one page (alloc_pages_node(..., 0)) yet passes slen straight
> to memcpy_from_sglist() without checking that size, so a multi-entry
> source totalling more than a page overruns the scratch and corrupts
> adjacent kernel memory.
> 
> Restore the source limit dropped when the scratch was shrunk to a
> single page: at the top of the function, reject a non-virtual source
> longer than a page with -ENOSYS, mirroring the destination side.
> 
> Link: https://lore.kernel.org/all/20261128145056.78807-1-fangxy@xiaopeng.com/
> Fixes: 2d3553ecb4e3 ("crypto: scomp - Remove support for some non-trivial SG lists")
> Cc: stable@vger.kernel.org
> Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
> Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
> ---
> Changes since v1:
>   - Moved the bound to the top of the function as a single explicit
>     contract, dropped the mid-function bail (and the added out: label
>     and goto), and used -ENOSYS to match the destination-side limit.
> 
> Boundary analysis:
>   - src_isvirt is true for DMA/non-DMA virtual sources; those take
>     src = req->svirt and never enter the "!src_isvirt && !src" scratch
>     branch, so bounding only the non-virtual path cannot reject them.
>     req->src and req->svirt share a union, so the existing
>     "!req->src" null check still passes for them.
>   - Hibernation (kernel/power/swap.c) is the concrete caller that must
>     stay served: non-DMA virtual sources of up to
>     bytes_worst_compress(UNC_SIZE) (139333 bytes on 4 KiB pages) run
>     through req->svirt, so !src_isvirt leaves them untouched.  zswap, an
>     SG decompression user, stays within entry->length <= PAGE_SIZE.
> 
> Testing:
>   - QEMU/KVM, KASAN probe build on d998a300b881 (7.3-rc7) with a
>     built-in lzo trigger and WARN_ON_ONCE(slen > PAGE_SIZE) at the
>     scratch copy.  Baseline: a 2-entry SG source with len0=2048 and
>     slen=8192 warns at crypto/scompress.c:239 and still returns 0, i.e.
>     the one-page scratch is overrun silently.
>   - This patch: slen=4096 -> ret=0; slen=8192 -> ret=-38 (-ENOSYS) and
>     the probe no longer fires, so the copy is refused before it happens.
>     A single-entry SG that is directly mappable at slen=8192 goes from
>     ret=0 to ret=-38, pinning the SG contract where there is no
>     overflow.  No new WARN/BUG/KASAN in dmesg.
>   - Hibernation shape, unaffected: non-DMA virtual source, compress
>     slen=131072 -> ret=0 (cmp_len=131590), decompress that back with
>     slen=131590 -> ret=0.  Herbert's unconditional check turns the same
>     compress call into -ENOSYS, which is why the bound is scoped to
>     !src_isvirt.  This is the acomp call shape, not a full
>     suspend/resume cycle.
> 
>  crypto/scompress.c | 3 +++
>  1 file changed, 3 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
