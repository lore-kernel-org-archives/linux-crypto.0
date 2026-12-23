Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006929;
	b=lhhAD9+JEJAhQzLZjksZII8BBbPQ0cydaosLdmTQkj8h68tSSN7zUoaEiCRtvMEQQ/1Q
	 C6KsgsFBZvSNoZaj32jEXT00faoHWlJWpg6QBvsXlDeCSACPNVEItPFJ8MArzs4ba4MRR
	 KZ7LjFB2fB9f5SKLCKe+2rqT6UXyoTYTi2rYlFnPcNHLv6FtASKk4LIaFBlNHpOPKA2oF
	 hoDYnLNXMJ0L8HkoihMT4tGgWBuRv9aCbh9OfauFt6YJaYi7qcLdV4pbZfd/qigXt+HEZ
	 eKjCwLKkM0ctp+SXYNBTJ3EruromdWv2K5NacHF0eWTeinPbC/VKitXx+eJ495TSHmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006929;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vJFHbI1Zg3G7ZDGnFeWObC9YywvRa8tLRUWERxJ1J/I=;
	b=FBFsBocR4TLw6m/CU20lnkymjIUzIScUE5fCoeGCQlB9tRm7gdCa+Dz5s/4GUqRqkihG
	 rc5OwLCsa9u/HhMsZcgq4lAdEZ5iPQeOY+LWpH2PX9d6Dq/Z/x8Wg4sLqu2J/OpeMfnDp
	 kINVyb4XdB5iAHmNxKoLjVvfk/3ZU2BpT3VHEemggBzLtxlXfE/vLQ+M036yJb6oOWwGv
	 nNNqqxHZj7xsMii6p38SarJ35DC53WiAHIFBsspcQtI6uOCi2DP7md7XNWDoM+JAXjmYu
	 ebM6sJvE2fIQ+Y0L0ELnHLwPNmHC+4fvdvgOF+xg5Z5AD5vcVh6u9bh6v5qFAPdCJeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gSoaV/+e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019C5606A31A;
	Wed, 23 Dec 2026 06:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSoaV/+e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB731F000DA;
	Wed, 23 Dec 2026 06:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006928;
	bh=vJFHbI1Zg3G7ZDGnFeWObC9YywvRa8tLRUWERxJ1J/I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gSoaV/+eTob0OheqDhHTwsRoV14PtQPZE784j5STDjY2R+vyDdtikoypFEdlNlJ13
	 WeEDIdLT+pyZDjRvgHqK7siDmFyevzyreaYvHrL1mTz91Hd3TPRJ3XQmr6sXXAXiMh
	 7qpZFb1x+Wb7gTEIkjxSGYaIJyz03PITrgxfRuYIvE6BfzFEoKxcchGXZMUeGlANJ/
	 jCvWf2JWf8SPWyA9+2avLyqMcNnOWDDkaFUQUPLXu3RUfnZEQ7rR73AaZIUbl3bLI0
	 pNE1sXU1ak5Z7AM27RerJveoPy+WdoxfHL+h0QpSBvCiW6qXPwrSmk8f+jEvytu0QD
	 sgDB2YLT1TIGQ==
Date: Tue, 22 Dec 2026 22:22:07 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-crypto@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH 3/3] crypto: aes - Prioritize library modes over template
 instances
Message-ID: <20261223062207.GF5662@sol>
References: <20261223054711.170101-1-ebiggers@kernel.org>
 <20261223054711.170101-4-ebiggers@kernel.org>
 <sashiko-outbox-285615@kernel.org>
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
In-Reply-To: <sashiko-outbox-285615@kernel.org>

On Wed, Dec 23, 2026 at 05:59:33AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does raising xts-aes-lib from 500 to 510 unconditionally override the
> Chelsio T6 hardware offload driver (xts-aes-chcr, priority 500) on x86,
> RISC-V, and SPARC?
> 
> Previously, xts-aes-chcr won the priority 500 tie when loaded after
> crypto/aes.c due to head insertion in crypto_alg_list and strict priority
> comparison in __crypto_alg_lookup().
> 
> At 510, xts-aes-lib wins regardless of load order, silently demoting
> xts(aes) workloads such as dm-crypt from ASIC offload to CPU execution, or
> to block-by-block generic C AES on CPUs without AES-XTS instructions.

xts-aes-chcr has CRYPTO_ALG_ALLOCATES_MEMORY, so dm-crypt never uses it
anyway.  And of course besides the memory allocations it also has quite
a few bugs including data corruption; it's not plausible that it's been
properly tested.  So it must not be used anyway.

- Eric
