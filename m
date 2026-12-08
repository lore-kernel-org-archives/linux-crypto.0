Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708467;
	b=lfxy9W+rfX54onsHZl1u7UE0rjRvZR8QerU7TXB5ZpcUqho7ooh8EhetGLCbKXkCisyP
	 jbvwiQjv/FfytrE/l++v8yqOeuUzOG/3cg2fD0pbIEKBixkjcijlZbDT5aorLmbHG1VI+
	 JAU/+OlzoPue9e+mwNBcx+8ls+1oB/2oju/pnaG8T9GAyz4mndLPnz3hEwKJSJ6XfamHO
	 h7GNbdeiAFMqAeQGXcgjXS/K34Hv6DgSbuYbY5CEaRxZrhq5H7dchvwrWQE4GoJ8f2i2r
	 0DTOfVG7dCi7ioS67D56t9mfpqjHtXZOXBNnhxtDCcdzv8+tS7UlMLdh7IfP+mS/SAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9Bj+1fc9Nq34t1ijwGcaIMG04hoPv8ibOH7Ntl9q/dY=;
	b=HH7W7zitAsrpdiikj4qyXzI+h5+0YqwCLTkGIjO+6iJfY//meMGBFBtewDTtUXFPtXLy
	 +mPifc3ndKaPKG2HqEyz+t6rSVQ6a9aerzfGdFjxOFaUWD2npNdqDolxCNnQket9A1KBH
	 FhoHohBGWt6Vcu2vEQ6cOXrOHBNMiLlUjIEg6ueaIMw9jpGnRJAl4EZIhAL3XquoqesS8
	 UU8aAP3Tex1Ed60yb7dq/9g7YuPPwk9J6/yOinB9KlY3y4iILF10eC4Rg5AA7tmpRpCjt
	 a0zh7BnPxzrLCxG1QDs6/fFe9WFCuPSOmppsv5g3lxwqShqnRohrlilfUdC73Dekpfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9bRr3rr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F56606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 05:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9bRr3rr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9BB1F0092B;
	Tue,  8 Dec 2026 05:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708467;
	bh=9Bj+1fc9Nq34t1ijwGcaIMG04hoPv8ibOH7Ntl9q/dY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j9bRr3rrxu/3Ek8WpWEcOH2cyf3jLtZt4E0epzCWq3rRnEK1GW3N+3fqBH6Tl3Y84
	 31MwPUo9Kcgr653JLBJeeryL+HgKxuE5xM+z8E3I/6av78EUtql//yxyZk3DRRwjMB
	 F66RYczghxmNW9w+UDtMoC5mms94aW0ux2hHPa6RhUYXmZeE0SJIAfoNIW8TCsS15M
	 hwX3kcvm9bXZ9RTQlLEPUCipsZwgePuUYBOxx6u2zH9jzlXPEMV0OS/vCKrV7sqUgj
	 mZgIdCzLvFrYdTVZvxfaFzY2Ul5JWFet+zv35Xdeqt591ye/fkNEuYB1FDxgoGSPC8
	 tDEW4eMVRylaw==
Date: Mon, 7 Dec 2026 21:41:06 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH v2] lib/crypto: tests: Test some longer lengths in AEAD
 tests
Message-ID: <20261208054106.GG33613@sol>
References: <20261206205025.171960-1-ebiggers@kernel.org>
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
In-Reply-To: <20261206205025.171960-1-ebiggers@kernel.org>

On Sun, Dec 06, 2026 at 12:50:25PM -0800, Eric Biggers wrote:
> Make test_aead_monte_carlo() test some en/decrypted and associated data
> lengths up to 65536 bytes.  Previously, it just tested en/decrypted data
> lengths up to 1024 bytes and associated data lengths up to 292 bytes.
> 
> This is needed to properly test arch-optimized implementations that
> process data in a non-preemptible context which they yield occasionally,
> such as the x86 AES-GCM code.
> 
> Switch to alloc_guarded_buf(), which uses vmalloc(), to avoid
> error-prone order-4 allocations.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> v2: avoided order-4 allocations.
> 
>  lib/crypto/tests/aead-test-template.h | 29 ++++++++++++++++++---------
>  lib/crypto/tests/aes_ccm_kunit.c      |  6 +++---
>  lib/crypto/tests/aes_gcm_kunit.c      |  6 +++---
>  scripts/crypto/gen-aead-testvecs.py   | 20 ++++++++++++++++--
>  4 files changed, 43 insertions(+), 18 deletions(-)

Applied to https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git/log/?h=libcrypto-next

- Eric
