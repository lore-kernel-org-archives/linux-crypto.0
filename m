Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991307;
	b=0EqDw4p+EnCBOfRx+iYdfw6o8HRsC3LmKo8N40KwNqIhyPQ7dGuYKPnZKvyjcVqw4GPY
	 k7Qqf02gA97T5PkanfGMPoXadVk53qlRh3u9EPdabYGjqWgMuf0A4AkZbP0+yxpBFT+TA
	 JZcfkpsbaV/Pnhvgua/POnvSyfNVuM0XYBCJ5detPCwIDbPr02spr20ER0sf70f3Bll1C
	 Ues14rllIm8IVbNLajmrn0dNSb9kl+i2vx47wgj9rUjLcoNVOyLJgeQ3scmuQOeK3HtoP
	 IrXeYpxLxOrpsDCM2TbwOkIsN/wGfevChKmE11kQH5ZJJjYV4ymFW6UiJHwhb6q8icQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991307;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AFDf9bBNV27O2RX0SIC8C8BwLeynXQhmuuoGrwXbtko=;
	b=mAcXn3vOwDtlOa5gY40NuesjZeNHg9AWdHZFreI5KaTZt3cFk2PhCszliZ3oCYFuaVzE
	 7+ys8Ehr1vcRkzSl/KwOS1NKruJCyo/hZISfPD1wlxyNMEvO8u1ucjvb34xdVAhEj7Of3
	 wp5qe0dpJneUpNNDO2Pry7DprjVGTleFhw1FQDEoExstaRx4Td5Txlqnu0Xe6bU/C7pjk
	 QKxlT3NLRcx0pWgXEG+D3/awRNBqxoPDQk5W8Fy78WON0LOCcq33cCtNtSN2d2bGNDGCg
	 vAe2dSPf37jvtlzWW/BAQ+a9KrUO39CqUS7THjtk/UzwhM0CMjUELf8UC5JPDDvuCRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=BEYjXf3F;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFB4606A32E;
	Fri, 11 Dec 2026 12:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFB4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=BEYjXf3F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=AFDf9bBNV27O2RX0SIC8C8BwLeynXQhmuuoGrwXbtko=; 
	b=BEYjXf3Fgry7bS6hrLIOAhNBbG1PlDpkRtNU2hgmtErOgnVt6vQvqEuMXBC5ajEgeVxzOH+MYi8
	PZHDMeGqmACWrf4vpQ0b5e2jA8BEKAeKxTfb8Re9UMFlyW/cMG7rxJe8sfGNq4QPm6a4R0CO+aAeX
	vhAFPL810lxak4Eve4mqLjPynFahmcxjovPLcWGeWcwdYqk/tyO7URBE29MgA0YFkatGw9Y43Pe5o
	NbJXxZaFSxFvaISJotXBOouQEE68uh2vl71CcGunVKjgq05XKrXJawQeh8eKXIM7OzOj+v4YpbXRA
	3Dpx703wnqliaIbfvpr6zJ8qY7DPcj69vB7Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzWV-000000082gT-2eH6;
	Fri, 11 Dec 2026 20:14:52 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:14:51 +0800
Date: Fri, 11 Dec 2026 20:14:51 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Pengpeng Hou <hppiscas@163.com>
Cc: davem@davemloft.net, tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	ebiggers@kernel.org
Subject: Re: [PATCH] crypto: x86/aegis128 - select the skcipher API
Message-ID: <axvpO5ppICUjPnBF@gondor.apana.org.au>
References: <20261130123139.71764-1-hppiscas@163.com>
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
In-Reply-To: <20261130123139.71764-1-hppiscas@163.com>

On Mon, Nov 30, 2026 at 08:31:39PM +0800, Pengpeng Hou wrote:
> The AES-NI AEGIS-128 implementation calls the skcipher_walk_aead_*()
> helpers and skcipher_walk_done(). Selecting CRYPTO_AEAD does not
> ensure that the skcipher implementation is built at the linkage
> level required by the AEGIS driver.
> 
> Select CRYPTO_SKCIPHER so built-in AES-NI AEGIS-128 does not
> reference a modular skcipher implementation.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 3a7dfdbbe333 ("crypto: x86/aegis - stop using the SIMD helper")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>  arch/x86/crypto/Kconfig | 1 +
>  1 file changed, 1 insertion(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
