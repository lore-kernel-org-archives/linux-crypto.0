Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509408;
	b=WfPq54m7+nlS2OMe8FIawt5ATs07kpGTT9kGxEIyUl4ylAcD8msM6bh0gOmNMN2fAdQW
	 s48NV5imjfetkgPnR9YO1/L4vv6yftWVrD1BGsJk+7fK+7c+6PwqCf83np0KirSSNq/5b
	 HnNXivk/72nFKGwS1W66z29poB8fgLf42RW0QnzzQFsO2WFtQEtqz0DfvtWO9wAN1QacW
	 9wVflkyTdxLpkatK5eGPAQol32jorSjnRgV+Rb6Z8TR96XTYl2audikjKCuwqGGWsSvXL
	 Pw91PyGWj1KNJgvQFusC5rXeJ4ylYCMYewucgUudUyDyzXX7hgpQzCde5SNPjexfdmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509408;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QCpC65oeyy8waCiUz8jop/BP0k5Rs55HW28T6mevtpQ=;
	b=2TyDe5XPm46i3i4ppjGD5+45yDpLRSRohGDsVuk+m58M8WXDinqlLto+fq6jAO6fN7qZ
	 nYF8jVS1Tno9mfmVmD3u+vUl4SbBG6fJXTZbbnC6dR0jsOY2Vr+dxYJYiMBoYQHYb6d3D
	 ERSjA5BIpv9mkz55RoVz7MoG/mNOlMk6/S+qsMJ/W6k/Q7gZilFps2qMclqpfkDUh8MWr
	 W81LLBvztkINhQ7BLQ9+oWGqwOEd79v9lk8d14GOcqLzlqRBnuvCp1jAy2jw/Z5ZOiorY
	 35iuc2o6Zhul6zs+yXPAX9WFyOUYradW91rhWHbw9iiO+6JIH8Ta10PInMa/i/7UDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=jcYa3BGt;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB6A606A31D;
	Thu, 17 Dec 2026 12:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=jcYa3BGt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=QCpC65oeyy8waCiUz8jop/BP0k5Rs55HW28T6mevtpQ=; 
	b=jcYa3BGtdLWbdfYoMvzpbI1A9c7TtYK49NLzpXSIBP9nCcUJ6AtOVouxgkuxmf2Xa3oavB2PNT6
	1qNzVqr/6wsEbiKj+FLj+1zrflVo0QqIK6fxqyovjLjgh+eMWVVjcg5J3t/walg/a0MuZCXFzTNVz
	XcsS1Xu2PSS92pZj5hHZtgO9Ic5DfuTTr30Ay1BHx3DD+MdeQjoWLnJ16hdDQGCpIA3K6qILKKto9
	l3miEhVWPnCjIYt1c2kz21Gy53PyVBMcCvq7QzLr9vn2EPIIbczqNUmmJnp8OzXoMjln1OewE21L2
	BnPuQAhkwV9NtLxa5ntIJ8FAnu4hi5SivkHA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAJ9-0000000AJx3-1gmX;
	Thu, 17 Dec 2026 20:10:04 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:10:03 +0800
Date: Thu, 17 Dec 2026 20:10:03 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: shyckless@gmail.com
Cc: clabbe@baylibre.com, heiko@sntech.de, davem@davemloft.net,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	john@keeping.me.uk
Subject: Re: [PATCH] crypto: rockchip - Don't unmap the destination if
 mapping it failed
Message-ID: <ayPRGyu8OEBSOqNt@gondor.apana.org.au>
References: <20261209-rockchip-sgs-unmap-v1-1-602cfb0bef93@gmail.com>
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
In-Reply-To: <20261209-rockchip-sgs-unmap-v1-1-602cfb0bef93@gmail.com>

On Wed, Dec 09, 2026 at 02:00:03PM +0000, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When the source and destination scatterlists differ, rk_cipher_run()
> maps the source first and then the destination:
> 
> 	err = dma_map_sg(rkc->dev, sgs, 1, DMA_TO_DEVICE);
> 	...
> 	err = dma_map_sg(rkc->dev, sgd, 1, DMA_FROM_DEVICE);
> 	if (err <= 0) {
> 		err = -EINVAL;
> 		goto theend_sgs;
> 	}
> 
> This is the only jump to theend_sgs. But theend_sgs unmaps both the
> source and the destination, so it calls dma_unmap_sg() on the
> destination entry that was never mapped.
> 
> Only unmap the source there.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 57d67c6e8219 ("crypto: rockchip - rework by using crypto_engine")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm64 (W=1, no new warnings); I don't have an RK3288
> or RK3399 board.
> ---
>  drivers/crypto/rockchip/rk3288_crypto_skcipher.c | 7 +------
>  1 file changed, 1 insertion(+), 6 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
