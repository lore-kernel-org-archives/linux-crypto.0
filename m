Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991938;
	b=EnH5J6+B4qCl7mx6K+LkdPWxHICrTmSaLkzlHdTnVkVOB5j8Niw9YrABH0dYb/q3Idk0
	 y/MPI84nOAZaIfoJLD+kqx13jrVVGg2iUbvd6gZ5v/1VPfTfQp2HSgkh3H/x077tn0h4K
	 C9MpT7OC6O/VBN3fk5k/CUJko/HixsreGW/7t/Phb0vA9ldDBtlptAT5zPv2Gi5mrDzCC
	 ueJW6sAkZkXqDQB1cPLpdU8Z0fYlFrgffxNOM9Yx28UG+G4cmw+nEz9ETDpcaKChe/VHO
	 tdxlymk8lfWbUZytcaHzSXzVdvRodMa1anO16DYGA+SVx1ziGJudBMqtjumVRwIafJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991938;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0MQlaax9jy4jwMod6KTynONpj+yb6hisL4B338p6yKM=;
	b=Hw2AZ41DhUKfLS9iMo+kyM1nymcNeM9bPYgdO0Ul23IdBYxq1kre1ZmWYGaznp3H8lqM
	 nJAGNlWxXElWDkp6MJHS0pg1/azjEP2uujT/tI9cNtkhWuoCAoeeTLcSUL3cwqtnMEF0O
	 3eS27yUUs1shQY1SrULHelVaahJfTyzyD7LLh/jYw+sHOk4Oij3GolW2zgFmJ6KkQ2CW+
	 85w0T+SzNckAcBgzBIYASNbRqG8VR/G7YTtMP9UVMIkIWmEw8hD3r66EHtb5scSt6dIxh
	 vX6GSXXuoO82iBObJInTdxGy4+jUfQbqhflJTcA+5RAo16S1SnsD81pPiJr1N4z/t/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=q+xzmM8j;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0AE606A32F
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=q+xzmM8j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=0MQlaax9jy4jwMod6KTynONpj+yb6hisL4B338p6yKM=; 
	b=q+xzmM8j+3QNEZ7XxTCcsounexK3JMCJF8ArJYS7koMoCO5eniXKSUotaBq/80eJvoxwPgp1Pjd
	Yac2WpQ5rP/F+TDQP1Cnq6Q23/ftPOtJkICou4E+UrGpYBRE0rZar2xvW98OufQKFOqgFrWUqZngr
	IyB97547t0sAi2zU/LaPRU6l8gYKh6IoMwkOEGwrm37ANVcDcdzefPJrnSIpLWo9qTAKgeEKKKAo4
	3iXZ1UKVGXb/083eIqKszoDAquJZ0iAGetUuCctIe+DcD84y59jZcb0DV4nFIlm+jpHil9lwTgwd0
	S71C3zFFby2mzObxKzidXGttoNI83LLu5HAw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzgq-000000082z1-2u9G;
	Fri, 11 Dec 2026 20:25:33 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:25:32 +0800
Date: Fri, 11 Dec 2026 20:25:32 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-geode@lists.infradead.org,
	Florian Bezdeka <florian@bezdeka.de>, Gert Robben <t2@gert.gr>,
	Arnd Bergmann <arnd@arndb.de>, x86@kernel.org
Subject: Re: [PATCH] crypto: geode-aes - Remove driver
Message-ID: <axvrvK7ymmARFbby@gondor.apana.org.au>
References: <20261204052433.2864924-1-ebiggers@kernel.org>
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
In-Reply-To: <20261204052433.2864924-1-ebiggers@kernel.org>

On Fri, Dec 04, 2026 at 05:24:33AM +0000, Eric Biggers wrote:
> Remove the geode-aes driver.  It supports only the AES engine of the
> discontinued 32-bit AMD Geode LX processor (introduced in 2005), which
> accelerates only AES-128 in ECB and CBC modes.  AMD Geode support was
> marked orphaned in commit 4af2468b82bd ("x86: Mark AMD Geode support as
> orphaned").
> 
> The driver has a history of long-undetected breakage:
> 
> - cbc(aes) was completely broken for ~3 years (v4.10 to v5.5) after
>   commit 79c65d179a40 ("crypto: cbc - Convert to skcipher").
> 
> - For ~13 years (v2.6.20 to v5.5), the driver stored per-request state
>   in the shared transform context outside any lock.  This caused data
>   corruption with preemptible kernels or with callers that sleep between
>   walk steps.
> 
> The last known testing on real hardware was in 2019, when a few users
> tested the fixes for these issues.  There has been no sign of any users
> since then, and the driver has received only mechanical and treewide
> changes.
> 
> Based on code analysis, the driver also still has several bugs:
> 
> - do_crypt() bypasses the DMA API and programs virt_to_phys() addresses
>   directly into the hardware.  This is incorrect for highmem pages.
>   It's also incorrect for the "aes" cipher algorithm, which accepts
>   arbitrary kernel virtual addresses that may not be in the direct map.
> 
> - geode_aes_crypt() busy-polls MMIO with interrupts disabled for up to a
>   page of data per call, then invokes BUG_ON() on timeout.
> 
> - geode_aes_remove() unmaps _iobase without waiting for active
>   transforms.
> 
> - The setkey functions clobber tctx->keylen before validating the key
>   length.
> 
> - The "aes" algorithm lacks CRYPTO_ALG_KERN_DRIVER_ONLY.
> 
> In summary: given the lack of evidence of any current users, the
> orphaned and discontinued status of the platform itself, the remaining
> bugs, and the presence of well-tested generic implementations of the
> same algorithms, this driver isn't worth keeping.  Remove it.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  MAINTAINERS                |   1 -
>  drivers/crypto/Kconfig     |  12 -
>  drivers/crypto/Makefile    |   1 -
>  drivers/crypto/geode-aes.c | 436 -------------------------------------
>  drivers/crypto/geode-aes.h |  58 -----
>  5 files changed, 508 deletions(-)
>  delete mode 100644 drivers/crypto/geode-aes.c
>  delete mode 100644 drivers/crypto/geode-aes.h

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
