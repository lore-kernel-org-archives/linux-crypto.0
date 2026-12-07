Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611085;
	b=VPYAVsrdx1JlDwQt2KsDQOExMzTyTxKg4FLjX2V4L6Z4JrbU95WMsU8rP7NeO0gMMw4K
	 2fuwOHuu+HHpOFIH4FZABYb5LI+aveugp7jzId8eoDGep3H8+0aondFBIkF1t2kCKK78s
	 GMbCKChHBMewjXTIMJSitpcG/ux0impO3OpqCRd2eIuaSiK0L+KJi4z10k04ibaG6dTcc
	 U4yGm9pJ5KyVMY2OV2R1Rsa19tSn3W1VlVWjaRxCAAAXFZ/AluJW+fnGuHBB82HFOGLls
	 kjXmfbpWUIIAumuyZokzmsl183pnOt4iuohBoB+AHRet+PQ33lCP0+MShsY/u+prRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611085;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Nw4Oq/C8rNEX7WSZnK3VjnLc7eMZhs0sp/6NJUmnlL0=;
	b=LnxuqwARt8I8NVSYaBCMPR/0f+dJnrdpkHAHAV6SDUo0xQ2nwcaup2QiQEC/KfjvbLY1
	 j5/pW2AO59X8oe9htKDDlRRyQn0xv9AetUTohuTUEHHAS73/Sp2ef7F/w3c3k1ttq6Dze
	 SNYCSAt/Az/Xo1H54/3uLuLfiuNtyk7lmBurbQbd3iMY/tORr6lHapgyAv0IjTa2mmE0m
	 3UP+3Lf6JZoUrTAjU9QNZkjY8fhxzf3KICo4sG9Ao8Vg3dSAfQKIpYD6oUrGnvoyRKlMe
	 euH+HJCsyrLbBAevljh0HTLNTW1D/IcpexOJdMUzo3CwQOAwp2ehW8Wj09gTt68sWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=nfP5nKDZ;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2DF606A31F
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 02:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=nfP5nKDZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Nw4Oq/C8rNEX7WSZnK3VjnLc7eMZhs0sp/6NJUmnlL0=; 
	b=nfP5nKDZaM+S2rKrFDJqg28ne12uKNESlYQlQ09wX0eAp3d23YSQO/f1jP1dWGLcCJh0M3pR3wa
	4osys/SAOf6NeMjDL6snFep152stcB2CyVs4eEA/CzgQm8J78m1Jzdv5A1O2jgtzcF/8L55MmVWJV
	V/k5v2OuzWQylLUl8ZmwUfxRyxLycyFOmFXVo9oy7LYjyCciliv3tuiskGJcoOU9kff5VBTID7Obl
	s/D7LcXQnhoPaD8P7gNJ0y5jIkGX6h+/24N0/foA7YcxnIfbPQZe6c0B+YU/ngMe7PO/W5CWpNd0l
	gIhlKgVwd0UFX3oMASTG00N6TJPFiBrLgB2Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOc5-000000067sx-42Rw;
	Mon, 07 Dec 2026 10:38:02 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:38:01 +0800
Date: Mon, 7 Dec 2026 10:38:01 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: adiantum - Use the AES library
Message-ID: <axYcCQKn71TGa1lt@gondor.apana.org.au>
References: <20261125032407.126634-1-ebiggers@kernel.org>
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
In-Reply-To: <20261125032407.126634-1-ebiggers@kernel.org>

On Tue, Nov 24, 2026 at 07:24:07PM -0800, Eric Biggers wrote:
> Convert the adiantum template to use the AES library instead of
> crypto_cipher.  This simplifies the code and also improves performance.
> 
> This necessarily does drop the support for non-AES block ciphers from
> "adiantum" (specifically, other crypto_ciphers with a 32-byte key size
> and 16-byte block size).  Such instances were technically possible to
> create but are not known to be used, nor were they tested or documented
> in any user-facing documentation.  The cryptsetup documentation, all
> online sources I could find, and all in-kernel references to "adiantum"
> all use either "adiantum(xchacha12,aes)", or rarely
> "adiantum(xchacha20,aes)".  And the Adiantum paper defines Adiantum to
> use XChaCha12 and AES-256; anything else is not actually Adiantum.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  crypto/Kconfig    |   1 +
>  crypto/adiantum.c | 125 +++++++++++++++-------------------------------
>  2 files changed, 40 insertions(+), 86 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
