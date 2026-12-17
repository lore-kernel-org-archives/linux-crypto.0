Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509686;
	b=FOqKZ6/A+JmyZpAfBzOyVzmmwaS9Y249qgVNaKF0jycTVceYVa2Cdb9/B2WU9PIhvQI+
	 aRwRPI1Q49tmcQgpruQ1X69TMNsh1eIrekPrlC44Q7+VJDDf7IMmtQ5BBW9SFrDqChCS2
	 neH5YGusQBQgRtz383vIDRebYrBsAKdTUVMgEKCMaEDI0kzANg32mPVGX/T1NOTPSu0hx
	 RXXobR8GWgOKv1hK9HEgNBYCXSoY/hLF8e//YqR161SkYmekalP57GGDrZuRH2poSnCHw
	 4MCKoelzNMUipouuPbnmEKBdB7sZcqbsMnuj1X/VkgWlHSeP3fPEx0qWGhXxditw0GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509686;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xhCiDBkR/VTQx9HSk8lpDz/zIoFedxohD4mY6oSdSVg=;
	b=xoLqmSuRmGo5rIkEtmydDED+vKlKr6LUlQVMoYRVfwughHF4AWk60Kdri+G2Ya3QQP2Z
	 6Ddfc4IWdxAWdJZb6oGJgoJtVbT5KNLuzl8fMv9Z7aux5wwP3lbDn39eShAYHcOtWPyrI
	 CIKY1xj25eK40d8FD8x4qpoE7vUQYkCsFIIEfTdQe2kLo7j+DISKMwhgerbFGOX/zu5Y8
	 +hCQKc47HxGwA89UHTnl7HwHT0Rg9VAc3F8oKYrGg83ZOBl/kDTNSPyRJn6GNnGQTcsJt
	 f7fCsurMiOiMhwfOl+YZ9mTJo4CErcsbg7UXXiYhFjM/EfezA91xPDVjkKi72gXVfdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=G26qioVw;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCDB606A31D;
	Thu, 17 Dec 2026 12:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBCDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=G26qioVw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=xhCiDBkR/VTQx9HSk8lpDz/zIoFedxohD4mY6oSdSVg=; 
	b=G26qioVw6odhfCZGv7JtNL5AFbM/E7xq9mjtZqDaW0WlEZRLgUCqkqUbXERPKR2TZIFwdRyR2LN
	9Z7J4spDZu1o78P6VrQANZw3Mg1yDfHAmhEdQGpW9bQ6KagwlOsUtNWNSNwidKnZSnMYqc/YHjz2Q
	c6VqgJQYP68RMbDjZFu1cluA7UrNf+zfciBAcx49O4Y7LZVSToW1tbRESEScUEnp9kJXdfWK0v3He
	oah9I3DV+89A28HzwEA1XxhFar1XB2GVlX912h7e87vAlhmSZ6djT2cWkGZekLDC/zOQLAkMKbc8l
	09y+vIWmG8TxZDD7WTPKEH/yTlexV+vYuW8g==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeANa-0000000AK6Z-3Q8f;
	Thu, 17 Dec 2026 20:14:39 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:14:38 +0800
Date: Thu, 17 Dec 2026 20:14:38 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, Olivia Mackall <olivia@selenic.com>,
	Linus Walleij <linusw@kernel.org>, Imre Kaloz <kaloz@kernel.org>,
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] hwrng: ixp4xx - Remove driver providing no entropy
Message-ID: <ayPSLr9_q8aTzGHb@gondor.apana.org.au>
References: <20261210083159.82775-1-ebiggers@kernel.org>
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
In-Reply-To: <20261210083159.82775-1-ebiggers@kernel.org>

On Thu, Dec 10, 2026 at 12:31:59AM -0800, Eric Biggers wrote:
> Per the "Intel IXP45X and Intel IXP46X Product Line of Network
> Processors Developer's Manual"
> (https://www.intel.com/content/dam/www/public/us/en/documents/manuals/ixp45x-ixp46x-developers-manual.pdf),
> the IXP45x/46x RNG is a purely digital PRNG with no physical entropy
> source (Sections 2.1.19 and 24.1).
> 
> It uses a 128-bit linear feedback shift register fed by a second
> deterministic 42-bit shift register, described as a PN (pseudo-noise)
> sequence generator with maximal period 2^42 - 1, shifting into a
> 16-word (64-byte) FIFO (Section 2.1.19).
> 
> On power-on reset, the FIFO pointers and all internal flip-flops outside
> the FIFO are initialized, and after reset clears the unit initializes
> itself and begins filling the FIFO (Section 24.4).  The hardware exposes
> only a single read-only FIFO register with no control, seeding, status,
> or health-check registers (Sections 24.1 and 24.2).
> 
> Consequently, as documented, it provides no true entropy at all.  After
> power-on reset, it deterministically fills its 64-byte FIFO with the
> same sequence on every cold boot and every chip.
> 
> Because ixp4xx_rng_ops left quality at 0, hwrng_register() defaulted it
> to 1024, crediting full entropy to the kernel CSPRNG from a
> deterministic PRNG.  Lowering quality is not a fix: any non-zero quality
> would still allow hwrng_fillfn() to credit 256 bits of fake entropy and
> prematurely initialize the CSPRNG, quality cannot be set to 0 to disable
> crediting, and /dev/hwrng should not expose a deterministic PRNG.
> 
> Remove the driver, its Kconfig and Makefile entries, and its
> MAINTAINERS entry.
> 
> Fixes: d7174bcb919c ("[PATCH] Add ixp4xx HW RNG driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  MAINTAINERS                         |  1 -
>  drivers/char/hw_random/Kconfig      | 13 -----
>  drivers/char/hw_random/Makefile     |  1 -
>  drivers/char/hw_random/ixp4xx-rng.c | 76 -----------------------------
>  4 files changed, 91 deletions(-)
>  delete mode 100644 drivers/char/hw_random/ixp4xx-rng.c

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
