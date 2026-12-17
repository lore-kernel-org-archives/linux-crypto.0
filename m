Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509223;
	b=p/cgJ5DIX6WSiog3QYeCDOzhvY9aU8qWRBcE3KpCOBzd/V8jkNofr7ud+ylPBpNF8xrl
	 tqqsn1VPIXdX1jitHpgryCEays8bnTkgfjEQzm43/cCng8cJtG3E8TzJIy8pkrmXd9rbZ
	 evKyoqwahxh1AQoLNQCXNQA7ZCxxQbVIvurB6qwx9j0JvSwTpwoXjT90hrhwEzgjvRUM2
	 /nBM16EFcXrZ2VU6ouVpJkvb3ayLlLJqqNtwdKR9JVKC3ByvPw0jIBhiho1QSJs1V0T/U
	 aH+Qfl1Y0Z+U60x7yvvR6NivKD9bLDlOTnJt27OQyIHEJHvi1wIlxTSB1v2h8so1bzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509223;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hfArPCKD+HpIc6O1H/MXos6Ru3Hl4KKMNLieWUtKZZI=;
	b=iIt+4Bfl1PD3TOb7qpw4rgnHulvcWKgT4waKMvoQ2Il0LN6TsY4sueVjfRosm2DzxTeA
	 0BqOnw6zqiNNmnXEe1ynf67doTsQyBhWH/ph8ZWYYfcbtcdw6NHI8YIc+xPwBtiMWCpJn
	 /LzI1OtdDBeThNZfCVnJCbCPeGsnve9Lv1zC8IoRufTfwo3f8eqkIlZX2aE/4NHheiOhg
	 /pGxpURedFGAa8KIKArTGgZABporjpZiSrnX+XpzayyQ92LY/vv5bQSNzLQEduzSBufMp
	 kK6VG2b1rsWqLuI8Dklvd3k30APvu4Ce7Kan5yqbIxZW0UZmkh8IAQ8m/SHM/cRuSzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b="UEnRR/I2";
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3363606A31D;
	Thu, 17 Dec 2026 12:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3363606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=UEnRR/I2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=hfArPCKD+HpIc6O1H/MXos6Ru3Hl4KKMNLieWUtKZZI=; 
	b=UEnRR/I2q0PL8b6T94uyk6ABNxC2eqIdT78D2kHGxEsgvectus3WGEfMl36dgdOv774zJ+hq8rh
	vSyTeS2LTEPWo1QSQ6n74gPMiclwWTWzhwpCwfIguaKRQvuPBQnglUNzW4009NS/om8Q8lYN/xbVT
	NB8jmYBfGac5wpkSmFhHzAp2238t+RInJ4OdoIvBOyGL5pHaHU+uHmEwoo2YJ0qYKxgmqDXF48GGB
	dy8bp3bkiAc7JIpnDz5GSJrpp2Yy+SRpVNFWL8AYZ427c5vVYnkkwXp9H4uZ6SODkI/Cj8MuFS3WC
	fGXeKpbbXnFaBg/Ez3Ix+O4s9BQxAnN+jWSw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAG9-0000000AJsi-42F1;
	Thu, 17 Dec 2026 20:06:59 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:06:57 +0800
Date: Thu, 17 Dec 2026 20:06:57 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] crypto: jitter - fix permanent health failure flag
 using &= instead of |=
Message-ID: <ayPQYTtA_CVqVIal@gondor.apana.org.au>
References: <20261207201010.995794-1-rc4d5a@protonmail.com>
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
In-Reply-To: <20261207201010.995794-1-rc4d5a@protonmail.com>

On Mon, Dec 07, 2026 at 08:10:27PM +0000, Ryan Prinz wrote:
> jent_read_entropy() is supposed to permanently retire a jitter RNG
> instance once its startup retest confirms a health-test failure
> wasn't transient. The line meant to record that uses &= instead of
> |=. &= can only clear bits already present in health_failure; it
> can't set the permanent bit on its own, which is backward from what
> "mark the permanent error" needs.
> 
> In the common case this line runs with only an intermittent bit set,
> so the &= clears health_failure to 0 instead of setting the
> permanent bit.
> 
> jent_health_failure() only reports a failure when fips_enabled.
> There, crypto_jent_get_bytes() panics on this same call's -3 return
> before any later call could observe the incorrectly-cleared state,
> so the bug has no observable effect today. It would matter again if
> the panic-on-failure behavior ever changed, or if this code were
> reused by a caller that doesn't panic on -3.
> 
> Fixed by using |= to set the permanent-failure bits instead of
> clearing everything else.
> 
> Fixes: cf27d9475f37 ("crypto: jitter - use permanent health test storage")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
> ---
> v3:
>  - Updated to correct function name crypto_jent_get_bytes().
>    (Sashiko's automated review.)
> 
> v2:
>  - Corrected the description of this bug's impact.
>    jent_health_failure() only reports a failure in FIPS mode, and
>    the caller panics on that same -3 return before any later call
>    could see the incorrectly-cleared state, so this doesn't let
>    entropy generation resume from a failed source the way v1 said.
> (v2-v3 found by Sashiko's automated review.)
> 
> Verified with a standalone check mirroring the exact bit values
> (JENT_RCT_FAILURE = 1, JENT_RCT_FAILURE_PERMANENT = 1 << 16, etc.):
> the unpatched line reduces health_failure to 0 starting from an
> intermittent failure; the patched line correctly preserves and sets
> the permanent bits.
> 
> AI Disclosure: An AI assistant was used to assist with the
> analysis and testing. I have verified the issue, the fix, and the
> test results myself and take responsibility for this contribution,
> per Documentation/process/coding-assistants.rst.
> 
>  crypto/jitterentropy.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
