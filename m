Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611464;
	b=NhuMVOQs8Wkt97N8FKeboV6lq2VzSyoGw6Ag1AcPCgNB4Toid2tjfpkeJa1+loQaZUlE
	 tmrcsAcnaQBV2Fao8/X2GgcdRRLONiI4OxJgSQw3pzc0f0zD42wpmFsJ6sKEV3bz2rlAY
	 TeDi3mZDQFyFwVZA8Gofq44Wad3eBia2styOGPG0wZzyACsfmSlWceSlvqxQ2loQJPyPg
	 smN3Peu+R+3X4Gs02A7H7fhE1zvB0ZdFTLS8uxB29RYp4Rg2+VFagBwd0Z/mvckDhxyl4
	 bs4L4FyKbGsQqWIzDBpsa0q16bzD/smENoPsZMX0K5leOkX64noQWq5Fb0ovlXCh8kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611464;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=t/xV5dZyfvcGLl6cX4iz/SGJ4vmAwCEJjr8g/oHYh5I=;
	b=Hl/2r/Dg3tRjafa0R6zhE/MK0PdUzkhF/6ndpafsJBwyqFV4HTiNaXhG8czX4xeLg5yN
	 tTEJDQNIgKApYCYwSTUss8bxyLQePVD2wo0zvDCJHrq29xn2zBQdcAGcFEq38y9iR5FI0
	 FCPakYsd1dDnHPYeqWpZlaX7e4L+6FkXAbl072UdY6p6V0Yv6cM5KVM9rJ/9K0PxJlDxq
	 6icpffqgYJiLFwt5G15yxA4Au+uHaF806IJWqhjoxbVtBBgSQI4EbgIfMRLsMmDUXgcxX
	 CjiLRgJ7wAc0GHSsKVmJmemPqGrVamUU7OoX42AbUfJCHBhl0vh6nQvXD0C5iVhXgyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=IVy+17AH;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E30B606A31F;
	Mon,  7 Dec 2026 02:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E30B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=IVy+17AH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=t/xV5dZyfvcGLl6cX4iz/SGJ4vmAwCEJjr8g/oHYh5I=; 
	b=IVy+17AHOpvkEzPmUmLIQ4EosP2ZltJMsQk9ldKyFJ+aVtP7YMJy4nXZ0niq9tAXJsW8SB1AVGc
	Kdpe8jZ6+Sn2ZFlwgC0RTFucPZEAc2/hBH1Tv8cjFLmO4UOzMIi/QtSU4tllC7HONr7MJ/wUI5NSo
	L6sT4IM34He9nr9ER/GGKrjFUy8IDkc5x4JylE/hfel1q8jpaHQDptjcKBR73b/Xst9g+oIehkjXa
	QzWHsi/aaWTKvOzfpOqBQrRwCr2XoBaqXE88MTinivRrG3AZu9v0fklltrryG0yPjbd5q5BbhXIeT
	jIyD2e4zPjHWkm+4KXD/lFCzI6mDZw84YotA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOiC-0000000683E-3D99;
	Mon, 07 Dec 2026 10:44:21 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:44:20 +0800
Date: Mon, 7 Dec 2026 10:44:20 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Ayush Sawal <ayush.sawal@chelsio.com>,
	"David S. Miller" <davem@davemloft.net>,
	Harsh Jain <harsh@chelsio.com>,
	"open list:CXGB4 CRYPTO DRIVER (chcr)" <linux-crypto@vger.kernel.org>,
	open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] crypto: chelsio - unmap the IV with its mapped size
Message-ID: <axYdhPPhbdxUFqlH@gondor.apana.org.au>
References: <20261127163151.59138-2-fourier.thomas@gmail.com>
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
In-Reply-To: <20261127163151.59138-2-fourier.thomas@gmail.com>

On Fri, Nov 27, 2026 at 05:31:49PM +0100, Thomas Fourier wrote:
> chcr_aead_dma_map() maps reqctx->iv with IV + reqctx->b0_len bytes, but
> when mapping the source or destination scatterlist fails its error path
> unmaps only IV bytes. For CCM b0_len is not zero, so the unmap may leave
> parts of the buffer mapped. This may violate safety garuaties provided
> by IOMMU for example.
> 
> Unmap with IV + reqctx->b0_len, as chcr_aead_dma_unmap() does.
> 
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> Fixes: 4262c98aab95 ("crypto: chelsio - Remove separate buffer used for DMA map B0 block in CCM")
> ---
>  drivers/crypto/chelsio/chcr_algo.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
