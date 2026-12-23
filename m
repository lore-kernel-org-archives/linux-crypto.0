Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054931;
	b=fjLp0wGOQBbTUNxHF0Zvw5+UkrHIMBewGKK16dFgASZTD8KV+zR1Bs479X3BFPCeZbCC
	 ZjvxrzTaGcxG9U0hrPw6oIkjXfRecGvjKk6uo91c99v0wkeq80Iv8FgAkKbpyC6uHu1ra
	 +s3jsj/6iWDOV0MlJX2MNQiJ3sddXJu0lxrY+6sSfu3+Z+r+C8LzUgt+RuFLIVw/7ium1
	 VYEK05wTVYZaND4OYN35WF1N1kCWKk+1Sssvb8JabCTiBNRfIJ6DD5HlyuiT+phM06OY4
	 W3NAfbGkIQnDdnasFDWCfdrGOqFTpSDolidY2tloR7itPYonbWDBtu9k1tH0GSThhig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054931;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0bm0GAgoAOCjNtT8pvbSSxO4F7ey+a/hiDU1zrR+PDg=;
	b=Oh9fbJIPpvZ1OTZl8bawrJxAl233rx7sK88Uu7u2MJQ6TjbH9ykJDxBugkNvFMBPbqv7
	 nCOtFOmu2v4IzP22RBhMyjBCGueU+IekeEpzp+d67mC7Z4fAdEaEiJhUsz6jQM4zE/EUL
	 VUXWHvHg5oE8Q3FrG86c69oFt4DzXGKKULZ0YIpm8Fu8DqQd+9EsMUjp+7CLML0FWMt5J
	 ev5IV+ftRH2avHCzsSXB2E8mByaxUdNNayWAWqfT3nPEsdxFqS5/HfzOPp31tJq8EFjvA
	 XlmyrtzbjWk8P7qmzv5elYcPTIlNK3LVkryv+n/oAxavw3wG1RPuvmzck7WFmKFumYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krnUA0pk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBBB606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 19:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krnUA0pk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90F51F000D9;
	Wed, 23 Dec 2026 19:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054930;
	bh=0bm0GAgoAOCjNtT8pvbSSxO4F7ey+a/hiDU1zrR+PDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=krnUA0pkTLz0PDLpOmIs//wHRuLSzwCJeafNic0zhR36/k1pqvKo8U6IUIXAxpkN1
	 soNio0DbSiAaEGVq+qlH9K2HSvRkUTSIB/wG5GBzY4OI8sxbvTxFzSawUm2uRG8zMw
	 kZF1490/4j+BN0R3zRsUJb6YA9L+ECJ0qpst/dafZ3OnMlZBCY7+bMX1FFFr6TVJrC
	 Ho2ps7iIjR5QQVxTvmI+YkAl0nfCZU7t8rjLRAa4Uzsj5vvWB9s4ovlXFAh5Po60Ks
	 IgeFF29QzEvsesGEIrJy+bYjkDFMthrH2vdade5hmiEnFq6lQxQu54N4ARs/bde1mo
	 H45tKGdTdjDrg==
Date: Wed, 23 Dec 2026 11:42:09 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH 0/3] crypto: Prioritize library modes over template
 instances
Message-ID: <20261223194209.GB6642@quark>
References: <20261223054711.170101-1-ebiggers@kernel.org>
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
In-Reply-To: <20261223054711.170101-1-ebiggers@kernel.org>

On Tue, Dec 22, 2026 at 09:47:08PM -0800, Eric Biggers wrote:
> This series is targeting libcrypto-fixes.
> 
> It fixes the cra_priority values of the library-based mode
> implementations (e.g. "hmac-sha256-lib", "xts-aes-lib") to be higher
> than template instances that use the underlying library-based algorithms
> (e.g. "hmac(sha256-lib)", "xts(ecb-aes-lib)").
> 
> This ensures that if the templates get instantiated (which generally
> won't happen since the direct modes mask them, but it's still possible),
> the instances don't wrongly override the direct modes.
> 
> To allow fixing this more easily, patch 1 removes the unnecessary
> priority boost from asynchronous hmac instances.
> 
> Eric Biggers (3):
>   crypto: hmac - Stop boosting priority of ahash instances
>   crypto: hmac - Prioritize HMAC library over template instances
>   crypto: aes - Prioritize library modes over template instances
> 
>  crypto/aes.c    | 24 +++++++++++++++++++-----
>  crypto/hmac.c   |  2 +-
>  crypto/md5.c    |  3 ++-
>  crypto/sha1.c   |  3 ++-
>  crypto/sha256.c |  6 ++++--
>  crypto/sha512.c |  6 ++++--
>  6 files changed, 32 insertions(+), 12 deletions(-)

Applied to libcrypto-fixes.

- Eric
