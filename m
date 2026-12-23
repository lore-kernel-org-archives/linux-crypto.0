Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008765;
	b=pz+CMmaNn2ENtZW3ybV+qCeaIDtuxrS4e7kO68R2Khdrn7WsvztAUZAMGw+2ozkjzhkC
	 lhUJ++yT9lYFDycYWJqvnukXneGxlu4QEw5ZKw8A4RfIOMLcmb9WP/z9NMznkKAI0wKII
	 /B4iR3mt8GqHBLuw3ORrDJPzkgwJFS7+2l6TOiZG7QUHc6oI9/8b1Dw6cT4nJ1cdW0xvt
	 QjwQxrx8qrT0SugdvFEi/sfeg0kXM3W1rR3TVF/DsWJmtAKHfPwzgHV+l4vAUjeuZdHxO
	 BoMdvoKBJAmUTooLSMe5XvQspKoKtuXjRfZ3AbwRpBZthmXfJg5ew2YNqCsNNN5Zrkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008765;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=omhh5oJ9G7kMv932k2/VRROz9iz7NxSq4MxVI8IzlBY=;
	b=1pQFvMMxh3D6EH+k37xvS8k3hjT1S2gaJ8QpTmn7IeyIxSgsX2JVzF69+gw4e/ZpyMzv
	 2hpWXbVIua1keATPBrpiargCgSXSwCwrZ/gfQBIANJWb8YwAUsI3XzdVBbK+16TrGC6iV
	 p8daHtOsQCNu236WMteWrD2uUWGnoxhc1Q18iWSypm11RdXSWa7d8P/+P4+UMXixOYzeg
	 94JITcfsc9LMoVRQE80CYuh1TWS1zYixy4OnsbnDMtMXEf/rmIp47iD/bTpdJA3X0ebkr
	 ZGe16y+GHv7cz6dXFf2/76rLHTPXdI33SV//7wUjFfFZCaNHd45RufNWyHNkx7dDShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AIMq/NfA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9084606A31A;
	Wed, 23 Dec 2026 06:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIMq/NfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 763181F000D9;
	Wed, 23 Dec 2026 06:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008765;
	bh=omhh5oJ9G7kMv932k2/VRROz9iz7NxSq4MxVI8IzlBY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AIMq/NfALeANJMMsuLwJtrq15VL1ylm5rmp/IVbhvhexQsvz4rMf1ESLTyUf4GJgv
	 6jBdzZfkXpjTkeUeEbg36iIPR5aEdIrdhEliSLqHyIur8ShHvS5C7NS9T6VlT/7QNH
	 WF5a1iKPZPjCdgs39Rim2E4dvpMumcEoq+EO3YwUNNErEZpqopjoz08nnVjQzvxV5u
	 NqFIxj9JaHjVrzo654J2KsylrB4HZZAbirjCYVnjeCa4/lXC0P7PT4NDlpFPkrI9KB
	 TRC7RP2c8QplTmoLVbJ7Rf+Fq9jNsrRU5bIbbWXyUinSZTohshauF6vRxlKdxih5no
	 HTBHW0OMyg8gQ==
Date: Tue, 22 Dec 2026 22:52:44 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>,
	Neal Liu <neal_liu@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>
Subject: Re: [PATCH] crypto: aspeed/hash - Remove broken software fallback
Message-ID: <20261223065244.GG5662@sol>
References: <20261223062446.186411-1-ebiggers@kernel.org>
 <sashiko-outbox-285651@kernel.org>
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
In-Reply-To: <sashiko-outbox-285651@kernel.org>

On Wed, Dec 23, 2026 at 06:37:25AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] crypto: aspeed/hash: commit message misstates AST2600 error-path
>   reachability
> --
> 
> commit c1a1420bb1e9fab3c8cf875da84e327875658e83
> Author: Eric Biggers <ebiggers@kernel.org>
> 
> crypto: aspeed/hash - Remove broken software fallback
> 
> This commit removes aspeed_ahash_fallback() and changes
> aspeed_ahash_do_request() to clear CRYPTO_FLAGS_BUSY and finalize the
> request with the error via crypto_finalize_hash_request() when
> aspeed_ahash_req_update() does not return -EINPROGRESS.
> 
> > Fortunately, this is reached only if a DMA mapping error occurs.  But
> > for the same reason it is untested and effectively untestable.
> 
> [Severity: Low]
> Is this description accurate for AST2600?
> 
> On AST2600, a 0-byte crypto_ahash_digest() reaches aspeed_sham_update()
> with req->nbytes == 0, so sg_nents_for_len() sets rctx->src_nents to 0.
> aspeed_ahash_dma_prepare_sg() then passes rctx->src_nents == 0 to
> dma_map_sg(), which returns 0 and makes it return -ENOMEM.
> 
> So the ret != -EINPROGRESS path in aspeed_ahash_do_request() is
> deterministically reached and testable on AST2600 for 0-byte requests, not
> only on genuine DMA mapping errors.

Bugs are the norm for drivers/crypto/, so no surprise there.

Might be worth fixing separately, but now we know that no one has tested
this driver in the last 18 months at least on AST2600.  The self-tests,
while incomplete for the drivers, do at least cover empty messages.

- Eric
