Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176505;
	b=MNP0JVAA+GQcu18/ZVAZWfLqUGu7lvCBaHjsAvFFy/Q/cmXLputIqOPNriq6bZiRPx6v
	 XFTvEgKuiTLC5hGSS/5FkTFihO7oXI7XrsJGsWhWRRJd+8w/ckjfjyOnxfybxI6kHgKCJ
	 za3zb/7m2KRhUaF+P1Qu9JgAC33wxGL5EY9w44EHzKn8Ls/nDRjaZABMfr4o/QBo+XuSi
	 LgwqyzP0Bq6E4ZXrV3tub2XtiyRW0i5ryr4CcYSpCX+JUWJGBViyHoEbV1RvSsnUi6qsu
	 DrNZOtA0cH+AIMrDhb4v+ooyJnBH89r+izznhK9nC0Jl2zY04C/9L00g99Z53R9bKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176505;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sx3EoZOBatdiPhwyUl372rJF78VkFo3rBR00vVq5LP4=;
	b=xH4UYVENqVa1retpjVJMh+g5eIRrRaiK86jPpxzWSloxkqYVBZhiPDJ2EGiMYl510ISm
	 SCdSHceJaZWo0PU+9Ngf5OKihx9sQyXmSHTkl4+SphZ0wiwQtyIKhKCeKTCd8YkweLLC/
	 kzZHeSlqW6P8ZrntKGtWCVDPcA+txUomTXyqrswm0gZkEOLt2IFH3JNIHqHlnaWMkZBHA
	 aMHjYSGytXRV3zvunb/xBjU8Ujrk1PR41d5TqHzaL+jyHf8EMsCiAoiUBVVc4Z0TDD/JG
	 WQQrdf1MaEcBYs+By2tLsTwc/dwlBkFBKWXoze9T5A96qceSP8GMUPSyATQo5KrxWoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJXqpyt2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBBE606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 05:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJXqpyt2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075301F000DA;
	Fri, 25 Dec 2026 05:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798176505;
	bh=sx3EoZOBatdiPhwyUl372rJF78VkFo3rBR00vVq5LP4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TJXqpyt2bkk+ahMl64QBxZqQpkkTJLBEN55WQHOHtkCWygiGnhAD0WuLRgYkdzNXP
	 SbgPAJEA/q/sVELAQz0gUe8IEiBSUZu+M8w0E2vORxylFapWZB5iUR3dsAXvZRU+B7
	 g1xyPiq+x0qO/TcbvWBo1cS+5IIUh0BQ89qO7FnYoC1o2sYsnP1hvkjIkb7G1EAvEi
	 hcZkSz7hwfYXp7cZDF345nQ4IoM5oS8uZX2TKjQvSYGXHN17VguKm8YZOUAImvE0F6
	 7HUwRcN8szLG2+AWbChMsw1RHABaXCeFK/N7OMunMrAnkENOCGbPU4rQ5KIqi/CwFN
	 yb7cLvS0mo/lw==
Date: Thu, 24 Dec 2026 21:28:23 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>,
	Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>
Subject: Re: [PATCH 4/6] crypto: skcipher - Remove dependency on CRYPTO_ECB
Message-ID: <20261225052823.GA592378@sol>
References: <20261223230218.34649-1-ebiggers@kernel.org>
 <20261223230218.34649-5-ebiggers@kernel.org>
 <20261225040850.29649-4-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261225040850.29649-4-laveeshb@laveeshbansal.com>

On Thu, Dec 24, 2026 at 08:08:48PM -0800, Laveesh Bansal wrote:
> On Wed, Dec 23, 2026 at 03:02:16PM -0800, Eric Biggers wrote:
> > With lskcipher removed, the dependency is no longer needed.
> 
> A few drivers still rely on this -- sun4i-ss, hisi_sec2, keembay,
> octeontx2, sa2ul and aes_s390. They allocate an ecb() fallback but don't
> select CRYPTO_ECB.
> 
> I checked minimal configs. All six lose CRYPTO_ECB with the series. I
> tried aes_s390 that way under QEMU. Its ecb(aes) stopped working:
> 
>   aes_s390: Allocating AES fallback algorithm ecb(aes) failed
> 
> > +++ b/net/quic/Kconfig
> > @@ -12,6 +12,7 @@ menuconfig IP_QUIC
> [...]
> > +	select CRYPTO_ECB
> 
> Can we handle these the same way?

All 6 of those were also missing the selection even before commit
845346841b77 ("crypto: skcipher - Add dependency on ecb"), and 4 are
missing other selections too.

I'll be handling aes_s390 separately by migrating that code into
lib/crypto/, which by design cannot have this problem.

That leaves just the drivers/crypto/ ones, which don't really matter,
especially when they never worked in the first place and are missing
other selections too.  If I resend this patchset I'll add on the
selections there, but I wouldn't consider it essential.

- Eric
