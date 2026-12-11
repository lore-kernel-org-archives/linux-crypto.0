Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992095;
	b=fBdx4iksGYuPABTZh2Ueq7GseMi85sV9tZ+3cOp1sHQi6TEpE8FDM46J4XFhTtw3b5Oe
	 rxZnFxlZ3Dr+iT4tqmbPTSifndSJEUeCuh2YdduHg38UOcUUZNuLzxOj7/sfnhu+/bhQF
	 SuqYMxvJGPFK7hJLt980SXIX4TF9zHd3P362YebLcNWKGEgEnTAnBnLyujyfMkJWas4h7
	 5q1tPjniV0Gdptrlm04dlVcQNOr6ry0aIR6yPvrGtUA9ZGsX8vysOHG5iPuGrTnQbwmJ5
	 pPTS5489/x8PkmgVfwhGyGjj8BB8aGzPeWJBoyYFeqaGuGY/77gFygtBJIRZmwFdt8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992095;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jAbF5a2FD+FuX6wajrfPMtEPdpgTVKk2Mr/PaM1qbUI=;
	b=zva6KzWlnEQjjxuZ1aTKx4CfOXaTUe79ur6g6u2uvpSY7g1F35Vg288QjU2xCePzSOMy
	 l7YrbKanHFCvNKjZGRXSNlLxBObNhgjKZVrJ/0kA9x413DxpYkirxewmeM4nToQz8Y4li
	 KTfA8OaR5meQROKyyvOL3Yz08BlR103gl6nAKf3XN/ale70qRd7wa72pYwwVLZGg5zr/W
	 zcc0bdpokz+Hw2oFH5LoOJIM1McsZ6ejcfjV2tUQ3bjgWmlzCLYjqasOP+74xLDtTyUWK
	 6KS48ooWYH5rNa3aSEdIJ5IX7GzgCSE9YEc/pf5nBn/oJzSho1XekZt1YPAI+SyqEFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=C2bz2zAC;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FD4606A338
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FD4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=C2bz2zAC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=jAbF5a2FD+FuX6wajrfPMtEPdpgTVKk2Mr/PaM1qbUI=; 
	b=C2bz2zACa6OL1mFWQNZXDJWFHD1ZvNVh2YALFBMF07SLR+Fx7lbxqNCubhGLmNTlDb/iocQc47A
	rLQb/4OEQ6gfnhBIuMv+m46sHCvK/ZcLnHKtuN1w4D91OdKl42tc2iWDtmZNd1NT0ktXMEI21zVJq
	qkdGZYEvyyVKnbljIbGoMPeXw+LGZjiVAy/NlaawRfYGpZ7emnnofbqEEyGFuzHZNMQKFQrS/9jWB
	/lzAqO9tBPfk5zGwdibytoulNePRFpftY0D3y/iGYvuwDeaPpKYcIcgdK/6FcBEi9wQIq9bdGfYXN
	+sPaGGNY0+5dWPmajxjW1bqzHxD/x5/LGpNQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzjL-0000000831s-1YgP;
	Fri, 11 Dec 2026 20:28:08 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:28:07 +0800
Date: Fri, 11 Dec 2026 20:28:07 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Wanhui Fu <fuwh1120@163.com>
Cc: clabbe@baylibre.com, davem@davemloft.net, heiko@sntech.de,
	zain.wang@rock-chips.com, linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] crypto: rockchip - fix algorithm rollback on
 registration failure
Message-ID: <axvsV9dt0g4vc-Gj@gondor.apana.org.au>
References: <20261204100601.1674032-1-fuwh1120@163.com>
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
In-Reply-To: <20261204100601.1674032-1-fuwh1120@163.com>

On Fri, Dec 04, 2026 at 06:06:01PM +0800, Wanhui Fu wrote:
> The rollback loop uses i, the index of the failed registration, for
> the type check and hash unregistration. Use the loop index k in both
> places to clean up the algorithms that were successfully registered.
> 
> Found it by self-developed static analysis tool and compile-test passed.
> 
> Fixes: bfd927ffa219 ("crypto: rockchip - add hash support for crypto engine in rk3288")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/crypto/rockchip/rk3288_crypto.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
