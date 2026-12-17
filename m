Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509419;
	b=yI3AQycyj0V+QepERIV7w9q8DDe3dEZrCVAfz09jraJrkeMk1hAWZfkVxBTMSH0IrnvQ
	 8G6ctnGRbCSh0G6Z7p6oiwvSg89Dq34SkpGRQJGzSRWy9i6+5Bu8+E6JJGMf82n92WBip
	 1933DKqZflESKyPRUZKgWeNd5CqVR57DWCLV22zdyd/Q3nPp362bZtd57IVKfu8SPULbu
	 uXR+N+E9HUhGyzzZBJfZHX2+5JcfExQNYav2ewipEQ7iZsnuRuNdfs9GqVOx3QcG+Cvxe
	 ZnRX4ytF+3t8xsuVRlSs/qDtH6sQNOqbEGX+SEDrpkTOS2Kz0OVRU4RBO/ovCftERyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509419;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eTISKxdGE7FlFwtHQrox/5aHlHi9nCnhvvzhDjKGB9M=;
	b=rtAGF9zcEvylgqgIpHI97Mb/glB/PeZ+w561MHH2aERdFG0V6gcWnTrJEXSaPriA8l0T
	 FqOZVaVnZ5bAEXevLCVtGfzQZV2DiKKr1gRDxiUUZp3jC9OJVIyMUo7j4jwGMrmQiWzJm
	 15opzJfI8yf5dWD+wGjfb9sNnWUDF2IZ2MjxYBwd+KEzczFWW3R5Tm+8SrUeLU3vMBHjm
	 PDIRbYar7BZiOVx6AtAlXVKSnWTi1gu3EpUtfDGQH/Ddxbx5MHdSmyujSVOekmqTI2Dob
	 ZPDtL6oxaxR9H6EBJsvswRNtBqSmEWzgJ+3/d6VRo03OHXupw3lpLH1UAjlmQuUNrHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Hpy5e4vd;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE7B606A32F
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 12:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE7B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Hpy5e4vd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=eTISKxdGE7FlFwtHQrox/5aHlHi9nCnhvvzhDjKGB9M=; 
	b=Hpy5e4vdTbTQ3GxgLwZWP7Jg5j+g+tc4Uqy8sNCIOfPujc+msE/5W4dyGn3zGp1+wjgza/GCmNm
	Pfor9SkHrtTO/aHRwDhpDtKepI98Jsza7MankBvVOYDPdzX0oCgWwa2+7l8r+BurLM7IhZ6SDZM0d
	IwbhDu0QcLE83MfqAtSBOOklPxPmzf18TkXc/Hj+HmkmyG1ehB97kQQ04oUhGoB42UaNkomj6u6e5
	ZoSMgiYOk17N4fZlCDO1LhNddYsdkQk/WdfFfuIf1nkHDc2beF17Xvn/Kw+EPJVtYkUC9YJY9/4KB
	0LGpbkQ67WM373yIKl4N6NH53cFJqrAXwS3A==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAJL-0000000AJy8-1j4L;
	Thu, 17 Dec 2026 20:10:16 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:10:15 +0800
Date: Thu, 17 Dec 2026 20:10:15 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	"David S. Miller" <davem@davemloft.net>,
	"open list:MARVELL CRYPTO DRIVER" <linux-crypto@vger.kernel.org>
Subject: Re: [PATCH] crypto: octeontx2 - initialize the hw context before
 mapping it
Message-ID: <ayPRJwjTmjM-DpC0@gondor.apana.org.au>
References: <20261209143451.92131-1-fourier.thomas@gmail.com>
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
In-Reply-To: <20261209143451.92131-1-fourier.thomas@gmail.com>

On Wed, Dec 09, 2026 at 03:34:43PM +0100, Thomas Fourier wrote:
> cn10k_cpt_hw_ctx_init() maps the freshly allocated hardware context with
> dma_map_single() and only then initializes its first word with
> cn10k_cpt_hw_ctx_set(). The CPU write happens while the buffer is owned
> by the device and no dma_sync_single_for_device() follows, so the device
> may read the uninitialized context.
> 
> Initialize the context before mapping it.
> 
> Fixes: e92971117c2c ("crypto: octeontx2 - add ctx_val workaround")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
>  drivers/crypto/marvell/octeontx2/cn10k_cpt.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
