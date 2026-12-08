Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708445;
	b=RE0+kQP5+VAwEoq7sxXW2DxN3crZi0clnyC42x4ZkCtb6okQ2YQMlGCawaLJH+diY2aa
	 DnIB7yvJS+4TGjRIldn8Hyij/YGzslNZY/6qvSW+mpJQ9bVUjnIFK26c2ejxAzlu+5oNc
	 xzdAgggxhxhp1FquQ1Hd3USf5cpgfrdxOtTlYNxXqXSdOvWuoFXIueAgG40XEBY5E2L/S
	 PPil6ZshckDCC4KlFgTBX8wY68lWiEU9A1Gt55h/vHzyXvSpkd2TS8CHz/Mb4y74WlRks
	 I8H78oOPR/qj26mUqMpQ4cq7C34motaO1oZXEXpIrgrXps+JhL4xEhe+emQWW97ARlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708445;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GCOHx9cbb5UpM0fNPgJ/ynge4xEkgvbFlqrLHGskOYw=;
	b=RZELivlHQCZ4oFLpjjxHfVwzy5vXmVBbF5rrMPEP6dPWa5qvGH5AidZG1mG6H9dQm+Xc
	 XmJFfb2ZrtOzuV2yZMO/7n/amGYcyOVqKrDZWQnhsRCv7fuXKEXljMb8kRx2ddIgmeJtS
	 oNyJf8JwANhqVuemwFY63ovkACDoxYNzfVDpjteFnZDi0RU58FzVuf3QmyMv7ErCCqy4I
	 /cFdc/CzZP1+L2TuBsnuyPSgDxgFLU03Wa4pmmLWGa682vZJL2nHCxgtzCs0awsTt4U65
	 +NnRJQoZJoeZNlokag2UXfvlXHyZ2JjfXH948TQS7fCe/iSzLHNRkY+HwqK3opGtpDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KriVX2IU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99765606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 05:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KriVX2IU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59FA11F0092B;
	Tue,  8 Dec 2026 05:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708445;
	bh=GCOHx9cbb5UpM0fNPgJ/ynge4xEkgvbFlqrLHGskOYw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KriVX2IUEurbwcNCvMyQm1PjaeMJDQ5RPRr8STWs1wwYXpJWqmtv30Oj4w1ZAuSbT
	 oE6va57Nv2oY4J2k16v/0dbwqU310PoPjj4Y9140R1FJOCL4akF5My0EAHttbHo2T/
	 EPAnvMVur3rkfiNhvxF+rZMs9ka9RbeCSM4ZChKDRDl7Mz5f9sC/OTWjTld1VONzZC
	 aYRq0CHuiyEievyp/Js3TVe73ZkwCgS4E1Xh+sdYInNGXyPCWK2/FuP2ugyNt3HXym
	 ivGgo6FGRwMkKbYNngKZ7EQ7+h17TEpcnmgeGYiXUhzusNYlTHmZoLgsCkswlZUUMl
	 iiOgcdhUl6RqA==
Date: Mon, 7 Dec 2026 21:40:44 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH v2] lib/crypto: tests: Test some longer lengths in
 skcipher tests
Message-ID: <20261208054044.GF33613@sol>
References: <20261206205106.172225-1-ebiggers@kernel.org>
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
In-Reply-To: <20261206205106.172225-1-ebiggers@kernel.org>

On Sun, Dec 06, 2026 at 12:51:06PM -0800, Eric Biggers wrote:
> Make test_skcipher_monte_carlo() test some data lengths up to 65536
> bytes.  Previously, it just tested data lengths up to 1024 bytes.
> 
> This is needed to properly test arch-optimized implementations that
> process data in a non-preemptible context which they yield occasionally.
> 
> Switch to alloc_guarded_buf(), which uses vmalloc(), to avoid
> error-prone order-4 allocations.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> v2: avoided order-4 allocations.
> 
>  lib/crypto/tests/aes_cbc_cts_kunit.c      |  6 +++---
>  lib/crypto/tests/aes_cbc_kunit.c          |  6 +++---
>  lib/crypto/tests/aes_ctr_kunit.c          |  6 +++---
>  lib/crypto/tests/aes_ecb_kunit.c          |  6 +++---
>  lib/crypto/tests/aes_xctr_kunit.c         |  6 +++---
>  lib/crypto/tests/aes_xts_kunit.c          |  6 +++---
>  lib/crypto/tests/skcipher-test-template.h | 26 ++++++++++++++---------
>  scripts/crypto/gen-skcipher-testvecs.py   | 18 +++++++++++++++-
>  8 files changed, 51 insertions(+), 29 deletions(-)

Applied to https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git/log/?h=libcrypto-next

- Eric
