Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507801;
	b=KV8hQMPQFZVMspcoinueerOvov2o+aqyQTKWJGgDZDSL0civYAJtBTNYFBjZl8Rc9fuJ
	 rqja9TgKnh8x2M30ice6Bf6ubVpBljf18TqW45rgkkqEZHCag6u6QJ/m1++VQtV4O+FlU
	 PeCPLgYRt4g7eG9HAL/0xiMC9S8gedzB9CdkKtAfBo3nv6e7v4M8g3iL2kkNqhPtLDxRB
	 NpqOG1QFT44uroGvLmhaORzxEfKjiwucCRA6LZZiJSEC/5sDgt0mrDgiQXAg+DmcE3wqy
	 sJGHrn3SBFKrfD1r1zsihp/za/fpUO8Pncu2uypdRopJmLH3gFYzg7BRzwUA/+FYBEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507801;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Vx7+onsmMqKzA1tqkxZA2D17BoN0kX0ar1HHm6KXgw8=;
	b=WCGdSsX8Cgvoe24FDOl8YMffU83I2xfA2SuIYHL93QlKTqrWPQmGd/13UcMGeQ+2Lffo
	 x3+rBbhwgI5t/PmnBpj6X2L4rg+eyEqbCSLWmXlhcVyryG2/6MoMFbItHKkRFPz3XnSH8
	 v9e8IE5c0B/JVD2VQABNaOePBxOz6Icx0abrMhdqnwkIef+Gu3xPCkgaclwl8hUFxSCe/
	 +Ot5UlTcfyNCjJg97QT6oMzVGqFcG1Q2kivDidJguIcuNkbwKCXuBu2fBNVitztmeZK3o
	 /b1d2Ddh6cRwAarn+3pEjpe+GuSF4eQeXeaHLcwulxxupmKaepKMgh9lHnS11+aLglg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=I4sSUguI;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D08606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 11:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=I4sSUguI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Vx7+onsmMqKzA1tqkxZA2D17BoN0kX0ar1HHm6KXgw8=; 
	b=I4sSUguIsCMs5VpxyaPR3N6OBVAzFgYBIUYh8x2S4vlVhT3L0hLsphu3DX191hKqfqbvVKSkEus
	+i7fExZGMs9nb5KznOn6S1kdrBscRoBw/vtT6LBICHTX4fNYzFwJP1T/gaiRnjSXEHr4WG9NaoK1r
	7Eyl/HUGvGlWaZIEJ52IwqsLP/x6SEclbvgVvmyA/7lwyUsf2LyKis7mm/uz28xHBhyWXynCIaLXm
	gV5JDj+F4fkKMJhjHwbIL1ytibJBqFI6lbeJB3u3gIvXaMecZjH0qmoMP4jAcgUpvzESxgVkYxfkK
	bmZPNIo3i/uG14t+RnPh3E/EIgPH++mASYKw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe9t2-0000000AJOV-3UkL;
	Thu, 17 Dec 2026 19:43:05 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 19:43:04 +0800
Date: Thu, 17 Dec 2026 19:43:04 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Rosen Penev <rosenp@gmail.com>
Cc: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	"David S. Miller" <davem@davemloft.net>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Arnaud Ebalard <arno@natisbad.org>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	Romain Perier <romain.perier@free-electrons.com>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH v2 0/8] crypto: cesa - fixes for the Marvell CESA driver
Message-ID: <ayPKyB89JbrxZlGW@gondor.apana.org.au>
References: <20261203020733.260995-1-rosenp@gmail.com>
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
In-Reply-To: <20261203020733.260995-1-rosenp@gmail.com>

On Wed, Dec 02, 2026 at 06:07:25PM -0800, Rosen Penev wrote:
> Changes in v2:
> - Patch 4: Fixes: the initial driver commit f63601fd616a instead of
>   db509a45339f; the hand-made padding and the IVDIG readback for HMAC
>   predate TDMA.
> - Patch 8: build the hand-made padding in a buffer of its own
>   (CESA_HASH_MAX_PADDING_SIZE). Long hashes now reach that path with
>   any remainder, and for a remainder of 56..63 the padding is up to 72
>   bytes, which overflowed the 64-byte request cache.
> - Cover letter: results under a 6.18 kernel with the full self-tests.
> 
> These fix bugs in the Marvell CESA driver, found while reviewing and
> testing it on an Armada 385 (Linksys WRT3200ACM).
> 
> Patch 1 clears the IRQ affinity hint before devm frees the IRQs. Since
> commit 8dc981ba2fad the hint is left set, and __free_irq() warns about
> it on removal or when probe fails after the first engine's IRQ.
> 
> Patch 2 suppresses the bind attributes. Transforms only hold a reference
> on the module, so unbinding the device through sysfs freed its state
> under transforms that were still in use, and corrupted the reference
> counts of the static algorithms for a later rebind.
> 
> Patches 3 and 4 fix hashes that the driver pads by hand: messages whose
> total length does not fit the engine's 16-bit length field, and, for
> HMAC, also any final operation with no data left (any update()/final()
> over a block-aligned length, or an empty message). Patch 3 stops the
> padding from overwriting the last SRAM-sized chunk of a message before
> it is hashed. Patch 4 makes the padding count the HMAC ipad block and
> finishes the HMAC outer hash in software, which the engine does not do
> for such messages.
> 
> Patches 5 to 8 fix the path used by engines without TDMA (Orion). CBC
> requests longer than the SRAM payload restarted from the request IV at
> every step, and hashes were wrong whenever they took more than one
> step: the hand-made padding landed in the wrong place, updates could
> step an empty operation, and hashes of 64 KiB or more were never padded.
> 
> The hash algorithms are still disabled by commit e845d2399a00
> ("crypto: marvell/cesa - Disable hash algorithms"). The concurrent
> failures that led to it come from a DMA pool double free, which commit
> 23073a888ba1 ("crypto: marvell/cesa - Fix DMA cache leaks on hash setup
> errors") fixed as a side effect: reverting just its req->cache = NULL
> brings back wrong digests within milliseconds under parallel load,
> followed by a lockup. With that commit and this series, I will send a
> patch to re-enable them separately, along with a few cleanups.
> 
> Testing was done on the WRT3200ACM with the driver from this series
> built as an out-of-tree module for its OpenWrt 6.12 kernel. The kernel's
> crypto self-tests are disabled there, so a test module compared every
> result against the software implementations: up to 8 threads, random
> lengths up to 140000 bytes, scatterlist splits, in-place and separate
> buffers, update/final/finup/export/import sequences and random HMAC
> keys. The non-TDMA path was tested by disabling TDMA in a test build.
> Before the series, about 0.5% of HMACs were wrong single threaded, and
> about 1 in 4000 hashes with lengths up to 140000 bytes; without TDMA,
> 77% of CBC results and most hashes over 1920 bytes were wrong, and a 4
> thread run hung. With the series, about 750000 requests over both paths
> gave no wrong result. With patch 2 the bind attributes are gone and the
> module cannot be unloaded while a transform exists; unload/reload cycles
> gave no warnings.
> 
> The full series was also run on the same board under an OpenWrt 6.18
> kernel with CONFIG_CRYPTO_SELFTESTS_FULL: all twelve algorithms pass,
> HMAC-MD5 included. An AF_ALG test comparing each mv-* driver against the
> software one (random lengths up to 140000, update splits, export/import
> through accept(), random HMAC keys, chained CBC, in place) gave no wrong
> result in about 1.07 million requests at 1 and 8 threads.
> 
> An AI coding assistant (Claude Code, Claude Opus 5.5) was used to review
> the driver, find the bugs, write the fixes and the test module, run the
> tests on the WRT3200ACM, and draft the commit messages and this cover
> letter.
> 
> Rosen Penev (8):
>   crypto: cesa - clear the IRQ affinity hint before freeing the IRQ
>   crypto: cesa - do not allow unbinding the device
>   crypto: cesa - hash the last full SRAM chunk before the padding
>   crypto: cesa - finish the HMAC outer hash when padding by hand
>   crypto: cesa - keep the chained IV on the non-TDMA cipher path
>   crypto: cesa - put the non-TDMA hash padding behind the data
>   crypto: cesa - do not step empty hash operations on the non-TDMA path
>   crypto: cesa - finish long hashes on the non-TDMA path
> 
>  drivers/crypto/marvell/Kconfig       |   3 +
>  drivers/crypto/marvell/cesa/cesa.c   |  19 ++-
>  drivers/crypto/marvell/cesa/cesa.h   |  14 +++
>  drivers/crypto/marvell/cesa/cipher.c |   8 +-
>  drivers/crypto/marvell/cesa/hash.c   | 176 ++++++++++++++++++++++++---
>  5 files changed, 197 insertions(+), 23 deletions(-)
> 
> -- 
> 2.56.1

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
