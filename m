Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991759;
	b=3b89WRSmkNfsc90k4Ccr1VpkPZFV8yvt1xXnMOJgpwqH+rzZ6IrP4p+VniP6vQXHxavN
	 yjFjQ5Kl1rcNxwX1MgPapuSjfmHFJ0b21Aau+WzEAfFZ5b/dtN0eABTOq3XMW4GyokmWB
	 EcH0JTimTVzGUDaBMoP1Gahikq5CpbNMjLjlfnM8QRql2uxG6ppdcAhFzXSUzrKW5ajS+
	 S/wfi1kvgXFT4vXVMgeEOUO7F1BB8+djg6ZE8KM0uovxw8lb8Ld/6do4aD0+jE2NU97q+
	 yQAHg41Kn2UYdP0x3DSxW9JBiFmSJD9PtASw2Kx7d9Pk565wQ0Nx6ib4+a4x8pFr+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991759;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fRB8hvwjGRv4SCNW6i9d7g5bwVCEObnlM81Z5s8VuMc=;
	b=kNyF1Mz3xvBFkPdm3QCHXAM8kZ//xNrNOYK+a0rGBMVmb9f1nPYZxfdqobL2KJnZfrFZ
	 JxpTvvtM2TpesWsm6zwia9hU45JPW6+ShdMm7x385cnCCfwJXzy6nvz3VVjQ/MU8X784G
	 OLGUSQ6EIyQX5N3UP48nbD1+yb9F0o5NU1VbOdrrsj8rLC7BRZA2NldtXSLsEioE+N/4w
	 Dp+XwJO1hiGMOr9cOQ1yjmNCfX8w1ZKlPwoBikIrmfZBs72wPhoT6urs1wdM/XanD6ZHV
	 J4Y9qy22IB+DUtvP7bIJmjP+43gHrptECyZUxOsX7TYunO1S/Wn0ap/+UN+ZwIPDEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=q7+g0nzd;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CF3606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3CF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=q7+g0nzd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=fRB8hvwjGRv4SCNW6i9d7g5bwVCEObnlM81Z5s8VuMc=; 
	b=q7+g0nzdd5zLYyM6W08JNlzFTFQbV1l9GERsAOLMuVPHMQ6l6JRBtrzW7D2+GqspUKVQkSWdmm2
	DsnS/wpFpOt/tBFeoxzt2pyPAqA5KAeQ0L37rZB9o3YtPEB2Sn8cE/kYeXPlr3wgQeaFGexuAIxc4
	+D8Pk2Wf/A41e2BYwF5pMFH+eT+gLN4WyNhzLiB+bgtNCo1YKlOR5Vg09HWodt9uWLUPogryJTsee
	Ou/6pH4pS5tYDdWru4qZ38d2jAeUJS0YVX9lCSFroQCiGRoBKtOs00K2ECg7Gyrm0Z8qdl5uvR4EM
	VQSouO5X19bJ2449OKt71LeqVUDHJkZfiw3g==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzdz-000000082rZ-1EGR;
	Fri, 11 Dec 2026 20:22:36 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:22:35 +0800
Date: Fri, 11 Dec 2026 20:22:35 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, x86@kernel.org
Subject: Re: [PATCH 0/2] crypto: Drop the Blowfish assembly code
Message-ID: <axvrC001h-prO5dV@gondor.apana.org.au>
References: <20261203053108.67661-1-ebiggers@kernel.org>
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
In-Reply-To: <20261203053108.67661-1-ebiggers@kernel.org>

On Wed, Dec 02, 2026 at 09:31:06PM -0800, Eric Biggers wrote:
> This series removes the x86 assembly code (and its associated glue code)
> for the obsolete Blowfish cipher.  See the first patch for details.
> 
> This applies to cryptodev/master commit e1ec0b1e859b0f
> 
> Eric Biggers (2):
>   crypto: x86/blowfish - Drop the Blowfish assembly code
>   crypto: blowfish - Merge blowfish_common into blowfish_generic
> 
>  arch/x86/crypto/Kconfig                  |  12 -
>  arch/x86/crypto/Makefile                 |   3 -
>  arch/x86/crypto/blowfish-x86_64-asm_64.S | 354 --------------------
>  arch/x86/crypto/blowfish_glue.c          | 196 -----------
>  crypto/Kconfig                           |   7 -
>  crypto/Makefile                          |   1 -
>  crypto/blowfish_common.c                 | 398 -----------------------
>  crypto/blowfish_generic.c                | 360 +++++++++++++++++++-
>  include/crypto/blowfish.h                |  24 --
>  9 files changed, 352 insertions(+), 1003 deletions(-)
>  delete mode 100644 arch/x86/crypto/blowfish-x86_64-asm_64.S
>  delete mode 100644 arch/x86/crypto/blowfish_glue.c
>  delete mode 100644 crypto/blowfish_common.c
>  delete mode 100644 include/crypto/blowfish.h
> 
> 
> base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
> -- 
> 2.56.1

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
