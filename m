Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991554;
	b=jpPHNBldCPH6XBHSkDl/iA7KeAz7lfD1X4WXSmVidfZ7NTQPrsrTErP9FvlI10XbAdUx
	 y/L+PE8LmsoKaZxaV4q8xsU3c6RYEVf9Y1Mgj9xfvn4KhLGCL2vWke0Q1/97tduuPn143
	 9rvs6bMM/EZjb/Qs0ktA3MgHvEb65eFYAxHZVcgeO0Y3b1c1yrbPJ6KEtVfE0sm9ZvzW2
	 thSa8V0CrJwQQp73GL39ARTb7kPQlYkOncsHGWqC7E17NfCNed6ncz709c94JGFjptLNE
	 P0pVULDqOthMDmxMGeSA6hYAhT/3f6re2IB1zMwuT3Q0GnfJ3PDdcwmRVYtaU00XiMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991554;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IAUsG1GQxTvXWQzTjW47OvpqqMQh7gbWI0017WABBGE=;
	b=MwMZpbVLdK2ROe52QG0dR7Z43wXbzYAaLPM0YdXMVBwxt1xNV4JTAOQqte2MefmaCN22
	 C7BNYtIkXhswlhoUPAWvn5wzFej2G49Y0TYFe16FcgK+PZd/WYsKrFeTVFjQqzJqeju0i
	 qrWkF4aov15CcFI2b4Ai3qr1AlSIzbCIj8cyfzLThrqDUTXUoj2b6S3yTDKw4aVt2PlLn
	 dw43mhcvsq/rTmv4YKyRE4xTqV5sndJsHgTvcKlGAIF/7/OfF/tLLJjlbtSgalEIwOaN3
	 iBV/ZtbvpDg+D9GOqgZQoZCsctoi0mDn3Bc/uqU/5upxkF1abwnlbIIB2HUKrEvVz0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=goNcMoBt;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD46606A31D;
	Fri, 11 Dec 2026 12:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=goNcMoBt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=IAUsG1GQxTvXWQzTjW47OvpqqMQh7gbWI0017WABBGE=; 
	b=goNcMoBtZseWebv56xpKO51T+O72byKADGqsSB9KI6Nve9nTT5xqwE1+3HLDv+6D4C/P5nZtw06
	hnokTGmUyx3zfD3SVtIgGcmeSV3CuiXxRGcM+/ER/dKK+T0XqD0ZhUGMjWzQaCp9MjrH3VdL4eAzI
	AdndPEPsRSUPBw9kiTDFe3dEoV6gGfMWb6HUhKQRfbItKpzN2IRimtE5Y42QxtPswRy8WxfR51ZLH
	kpYdb8ovZdekAXtNlDW9wCr0X/KvNH4csaP4EOiXpHASqDU3l6qPYlshI572MeNepzd/nVSE1VquQ
	oLAHEhXtEp2V9GrUF6+4kzHhJw2yVWQW9dyg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzag-000000082mJ-1O8u;
	Fri, 11 Dec 2026 20:19:11 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:19:10 +0800
Date: Fri, 11 Dec 2026 20:19:10 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Akhil R <akhilrajeev@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	"open list:CRYPTO API" <linux-crypto@vger.kernel.org>,
	"open list:TEGRA ARCHITECTURE SUPPORT" <linux-tegra@vger.kernel.org>
Subject: Re: [PATCH v2] crypto: tegra - Fix dma_free_coherent() size in
 tegra_sha_do_init()
Message-ID: <axvqPqbAr25erBan@gondor.apana.org.au>
References: <20261201130951.77541-2-fourier.thomas@gmail.com>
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
In-Reply-To: <20261201130951.77541-2-fourier.thomas@gmail.com>

On Tue, Dec 01, 2026 at 02:09:29PM +0100, Thomas Fourier wrote:
> tegra_sha_do_init() allocates residue.buf with rctx->blk_size bytes, but
> when allocating intr_res fails it frees the buffer with
> rctx->residue.size, which has just been set to 0. This could leave the
> buffer DMA-mapped.
> 
> Free the residue buffer with rctx->blk_size.
> 
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> Fixes: ff4b7df0b511 ("crypto: tegra - Fix HASH intermediate result handling")
> ---
> v1->v2:
>   - Remove changes to eastwood driver that was erroneously included
> 
>  drivers/crypto/tegra/tegra-se-hash.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
