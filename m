Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671558;
	b=hC7fS42NsdYB7yjeVRcDN2vMCv9e/nbfK3aAHTQV+AZ0JemA7I7bB+0xtUJCoa/h+PYW
	 mFUbCcDKDJEWVIgGg90aEbUrmm49fETxtYLAU26Zj52IXwEXjn8vV1rJiEfFqIDVR3IGO
	 P6NvG/oOApnepAQYYOdFNxEV7IuwtNWNeVM0+gIpFuwC6RdaLGRV1dIKTC9SLW7YsQYw4
	 WCTzVdq25wTPcOIpJg2TpFbJy024rYxHTBr35NW9hTso0uE/n1EPpF16QoU5rWI/bh6kl
	 8fTTZVxc/O6/8jhVcX3P2N4EFiJALagC6hpSYLXaofBBS9Htkk+pTsKVPq72vgDmEHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671558;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aLbPyn6bMPhpx9eP/g08rO90DA3P4GOX0qMbFMJq9v4=;
	b=OBu2Nwk/yAqelOoTP8lEPNsRyRpX2XXyLP7RFqL3Hk+s2gVzDVXkYDkrBJTv7/RSdZ3C
	 g58YQAqCYc9c1L1yvbYxFWQYT0mLrfFSZkGrwejWOa+VWSYAhUi+sN+XOXIWrrZ45XLr4
	 EznoFz0fLgwPH54F3Admwv3K0c6+gKPi9Kgbp226pv7Ky5fQLK/CH4cDbJuHOAQUiGdAn
	 4XT/PBPu520JUvatJq8gNlKIE8EY35tQqxipATnJ+wl514qqxm/r0dVvKokNNSFprhzGZ
	 BI4rivjZ4Vq3m3XQRxc8JCr8Cd9paDDxmxiccMLP0xnBtQclj36eVS5yKSxm2Z9IRXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J52s5AtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E0E606A31D;
	Mon,  7 Dec 2026 19:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J52s5AtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC961F0093B;
	Mon,  7 Dec 2026 19:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671558;
	bh=aLbPyn6bMPhpx9eP/g08rO90DA3P4GOX0qMbFMJq9v4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J52s5AtHuJShq6wIYC66N5PKAsk3pBt7fGUrF089bt1NBI/56IubYdqtgf+IeDYQU
	 73Z53y8jZRs3xim1BeIJX3pCReQm17pfqsyCVMq8PuPVmGMUQW5x+K+VTVTANFwh9h
	 PlqhgeNmWikMuSjesxduWfIIPT7q1PnKP4AAt5EJ9CfSytfwizmYyhbIHrHRFbtURt
	 xQcYRFXJ8xdHtCcuw5iWfjc2LyEEck0OyYgEg+0HudE2z5O/5p1sMADPmc0KIPWfOb
	 tgenVyem1odzveYPvGf79oOtYWkN3fpXhVXv9UkUqdUvO1pIjaVffPwlK86ODeswPv
	 lWYMKtpWnAKSQ==
Date: Mon, 7 Dec 2026 19:25:56 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 9/9] mm: zswap: Batched zswap_compress() for storing
 large folios in batches.
Message-ID: <axcHf9CgdfA2oxu1@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-10-kanchanapsridhar2026@gmail.com>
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
In-Reply-To: <20261201053711.8090-10-kanchanapsridhar2026@gmail.com>

On Mon, Nov 30, 2026 at 09:37:11PM -0800, Kanchana P. Sridhar wrote:
> A new batching implementation of zswap_compress() is provided for
> compressors that do and do not support batching. This eliminates code
> duplication and facilitates code maintainability with the introduction
> of compress batching.
> 
> The vectorized implementation of calling the earlier zswap_compress()
> sequentially, one page at a time in zswap_store_pages(), is replaced
> with this new version of zswap_compress() that accepts multiple pages to
> compress as a batch.
> 
> When the crypto_acomp is used to set up the per-CPU acomp_ctx
> during CPU onlining, the compressor's batch_size is obtained by calling:
> 
>   crypto_acomp_batch_size(acomp_ctx->acomp)
> 
> This is bounded by ZSWAP_MAX_BATCH_SIZE to limit the memory
> overhead and to reflect the store batch constraint of max # of pages in
> a batch. The clamped batch_size is stored in the per-CPU
> acomp_ctx->comp.compr_batch_size.
> 
> As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> per-CPU compression buffers are available for sequential and batching
> compression algorithms.
> 
> Regardless of compression batching, we always process large folios in
> batches of ZSWAP_MAX_BATCH_SIZE.
> 
> If the compressor does not support batching, each page in the batch is
> compressed sequentially. For batching compressors, up to
> acomp_ctx->comp.compr_batch_size pages in the batch are compressed per
> call to crypto_acomp_compress(). The first phase of zswap_compress()
> thus only calls crypto_acomp_compress() until all pages in the batch
> have been compressed. When this finishes, the compressed buffers and
> compressed lengths for the batch are available in the
> acomp_ctx->comp.sg_table->sgl scatterlists.
> 
> A new zswap_update_entries() then iterates through the (up to)
> ZSWAP_MAX_BATCH_SIZE SG lists in acomp_ctx->comp.sg_table->sgl,
> allocates zsmalloc memory and copies all compressed buffers to
> the compressed pool. All existing functionality on zswap
> writeback_enabled (or not) fallbacks under various error conditions
> denoted by the crypto_acomp_compress() return value [compression error
> is also stored in the individual acomp_ctx->comp.sg_table->sgl
> sg->lengths in the crypto_acomp_compress() fast path], is essentially
> preserved.
> 
> A significant zswap architectural change is that the batched
> zswap_compress() incorporates Herbert's suggestion for SG lists to
> represent the batch's inputs/outputs to interface with the crypto API
> [1].
> 
> The introduction of zswap_update_entries() presents an opportunity to
> optimize the task of storing a batch of compressed buffers. Subsequent
> RFC patch series will be submitted to optimize this phase by replacing
> zsmalloc with the SLUB allocator to improve zswap_store()/zswap_load()
> latencies.
> 
> The batching framework introduced in this series improves zswap_store()
> latency by a lot.
> 
> Validation was done with mm-unstable as of 11-17-2026 and with this
> patch series.

I said it before, and will say it again. Please drop this patch. I don't
think the complexity for this is justifiable. The improvement it adds on
top of the store batching is not worth it in my opinion.

You're holding the rest of the series hostage by insisting on combining
them.
